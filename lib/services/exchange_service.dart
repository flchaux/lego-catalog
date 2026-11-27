import 'dart:convert';
import 'dart:io';

import 'package:archive/archive_io.dart';
import 'package:drift/drift.dart';
import 'package:sqlite3/sqlite3.dart' as sqlite;

import '../app/version.dart';
import '../data/clock.dart';
import '../data/database.dart';
import '../data/ids.dart';
import 'app_paths.dart';

/// Contenu du fichier manifest.json d'une archive.
class ArchiveManifest {
  const ArchiveManifest({
    required this.schemaVersion,
    required this.appVersion,
    required this.deviceId,
    required this.deviceName,
    required this.exportedAt,
    required this.pdfIncluded,
    this.setCount = 0,
    this.copyCount = 0,
  });

  final int schemaVersion;
  final String appVersion;
  final String deviceId;
  final String deviceName;

  /// Date de l'export (ISO 8601, UTC).
  final String exportedAt;
  final bool pdfIncluded;
  final int setCount;
  final int copyCount;

  Map<String, Object?> toJson() => {
    'application': appName,
    'schema_version': schemaVersion,
    'app_version': appVersion,
    'device_id': deviceId,
    'device': deviceName,
    'exported_at': exportedAt,
    'pdf_included': pdfIncluded,
    'sets': setCount,
    'copies': copyCount,
  };

  factory ArchiveManifest.fromJson(Map<String, Object?> json) {
    int asInt(Object? v) => v is int ? v : int.tryParse('$v') ?? 0;
    return ArchiveManifest(
      schemaVersion: asInt(json['schema_version']),
      appVersion: '${json['app_version'] ?? ''}',
      deviceId: '${json['device_id'] ?? ''}',
      deviceName: '${json['device'] ?? ''}',
      exportedAt: '${json['exported_at'] ?? ''}',
      pdfIncluded: json['pdf_included'] == true,
      setCount: asInt(json['sets']),
      copyCount: asInt(json['copies']),
    );
  }
}

/// Erreur d'import compréhensible par l'utilisateur.
class ImportException implements Exception {
  const ImportException(this.message);

  final String message;

  @override
  String toString() => message;
}

/// Résultat d'un export.
class ExportResult {
  const ExportResult({
    required this.file,
    required this.fileName,
    required this.setCount,
    required this.copyCount,
    required this.fileCount,
  });

  final File file;
  final String fileName;
  final int setCount;
  final int copyCount;
  final int fileCount;
}

/// Lignes ajoutées, modifiées et supprimées dans une table.
class MergeCounts {
  const MergeCounts({this.added = 0, this.modified = 0, this.deleted = 0});

  final int added;
  final int modified;
  final int deleted;

  int get total => added + modified + deleted;

  MergeCounts operator +(MergeCounts o) => MergeCounts(
    added: added + o.added,
    modified: modified + o.modified,
    deleted: deleted + o.deleted,
  );
}

/// Résumé affiché à la fin d'un import.
class ImportSummary {
  const ImportSummary({
    required this.tables,
    required this.filesCopied,
    required this.replaced,
    this.manifest,
    this.backupFile,
  });

  /// Décompte par table (nom SQL de la table).
  final Map<String, MergeCounts> tables;
  final int filesCopied;

  /// Vrai pour « Remplacer toute la collection ».
  final bool replaced;
  final ArchiveManifest? manifest;
  final File? backupFile;

  MergeCounts get sets => tables['sets'] ?? const MergeCounts();
  MergeCounts get copies => tables['copies'] ?? const MergeCounts();

  /// Fiches (sets et exemplaires).
  MergeCounts get fiches => sets + copies;

  /// Photos, pièces jointes, inventaires, marques...
  MergeCounts get others {
    var total = const MergeCounts();
    tables.forEach((name, c) {
      if (name != 'sets' && name != 'copies') total = total + c;
    });
    return total;
  }
}

/// Sauvegarde automatique de la base.
class BackupInfo {
  const BackupInfo(this.file, this.date, this.reason, this.size);

  final File file;
  final DateTime date;
  final String reason;
  final int size;
}

/// Export de la collection, import avec fusion, sauvegardes.
class ExchangeService {
  ExchangeService({required this.db, required this.paths});

  final AppDatabase db;
  final AppPaths paths;

  /// Nombre de sauvegardes conservées.
  static const int keptBackups = 5;

  /// Noms autorisés dans une archive (aucun chemin ne peut sortir du dossier).
  static final RegExp _allowedEntry = RegExp(
    r'^(manifest\.json|collection\.sqlite|(images|photos|files)/[A-Za-z0-9._-]+)$',
  );

  // ================================================================ export

  /// Crée l'archive .zip de la collection dans le dossier temporaire.
  Future<ExportResult> export({bool includePdf = false, DateTime? now}) async {
    final date = now ?? DateTime.now();
    final fileName =
        'collection-${_stamp(date, dateSep: '-', timeSep: '')}.zip';
    final work = Directory(join(paths.temp.path, 'export-${Ids.random()}'));
    await work.create(recursive: true);
    try {
      // Copie cohérente de la base, même pendant son utilisation.
      final dbCopy = File(join(work.path, 'collection.sqlite'));
      await db.customStatement('VACUUM INTO ?', [dbCopy.path]);

      final setCount = await _count('sets');
      final copyCount = await _count('copies');
      final manifest = ArchiveManifest(
        schemaVersion: AppDatabase.currentSchemaVersion,
        appVersion: appVersion,
        deviceId: await db.deviceId(),
        deviceName: deviceName,
        exportedAt: date.toUtc().toIso8601String(),
        pdfIncluded: includePdf,
        setCount: setCount,
        copyCount: copyCount,
      );
      final manifestFile = File(join(work.path, 'manifest.json'));
      await manifestFile.writeAsString(
        const JsonEncoder.withIndent('  ').convert(manifest.toJson()),
      );

      final zipFile = File(join(paths.temp.path, fileName));
      if (await zipFile.exists()) await zipFile.delete();
      final encoder = ZipFileEncoder();
      encoder.create(zipFile.path);
      var fileCount = 0;
      try {
        await encoder.addFile(manifestFile, 'manifest.json');
        await encoder.addFile(dbCopy, 'collection.sqlite');
        for (final relative in await _referencedFiles(includePdf: includePdf)) {
          final f = paths.fileOf(relative);
          if (!await f.exists()) continue;
          // Images et PDF sont déjà compressés : stockés tels quels.
          await encoder.addFile(f, relative, ZipFileEncoder.store);
          fileCount++;
        }
      } finally {
        await encoder.close();
      }
      return ExportResult(
        file: zipFile,
        fileName: fileName,
        setCount: setCount,
        copyCount: copyCount,
        fileCount: fileCount,
      );
    } finally {
      await _deleteQuietly(work);
    }
  }

  Future<int> _count(String table) async {
    final row = await db
        .customSelect('SELECT COUNT(*) AS n FROM $table WHERE deleted = 0')
        .getSingle();
    return row.read<int>('n');
  }

  /// Fichiers utilisés par les lignes non supprimées.
  Future<List<String>> _referencedFiles({required bool includePdf}) async {
    final result = <String>{};
    Future<void> collect(String sql) async {
      for (final row in await db.customSelect(sql).get()) {
        final path = row.read<String?>('p');
        if (path != null && path.isNotEmpty && _allowedEntry.hasMatch(path)) {
          result.add(path);
        }
      }
    }

    await collect('SELECT image_path AS p FROM sets WHERE deleted = 0');
    await collect('SELECT file_path AS p FROM photos WHERE deleted = 0');
    if (includePdf) {
      await collect('SELECT file_path AS p FROM attachments WHERE deleted = 0');
    }
    return result.toList()..sort();
  }

  // ================================================================ import

  /// Lit le manifeste d'une archive sans rien modifier.
  Future<ArchiveManifest> readManifest(File zip) async {
    final input = InputFileStream(zip.path);
    try {
      final archive = _decode(input);
      for (final entry in archive.files) {
        if (entry.name == 'manifest.json') {
          final bytes = entry.readBytes();
          if (bytes == null) break;
          return _parseManifest(utf8.decode(bytes));
        }
      }
    } finally {
      await input.close();
    }
    throw const ImportException(
      "Ce fichier n'est pas une archive de collection Briquothèque.",
    );
  }

  /// Importe une archive : fusion (par défaut) ou remplacement complet.
  Future<ImportSummary> importArchive(File zip, {bool replace = false}) async {
    final work = Directory(join(paths.temp.path, 'import-${Ids.random()}'));
    await work.create(recursive: true);
    try {
      await _extract(zip, work);
      final manifestFile = File(join(work.path, 'manifest.json'));
      final dbFile = File(join(work.path, 'collection.sqlite'));
      if (!await manifestFile.exists() || !await dbFile.exists()) {
        throw const ImportException(
          "Ce fichier n'est pas une archive de collection Briquothèque.",
        );
      }
      final manifest = _parseManifest(await manifestFile.readAsString());
      final fileVersion = _userVersion(dbFile);
      if (manifest.schemaVersion > AppDatabase.currentSchemaVersion ||
          fileVersion > AppDatabase.currentSchemaVersion) {
        throw const ImportException(
          "Cette archive vient d'une version plus récente de l'application. "
          "Mets d'abord l'application à jour sur cet appareil, puis recommence l'import.",
        );
      }

      // Sauvegarde de la collection en place avant toute modification.
      final backupFile = await backup(
        reason: replace ? 'remplacement' : 'import',
      );

      // Met la base importée au niveau du schéma actuel.
      await _migrate(dbFile);

      final tables = replace
          ? await _replaceFrom(dbFile)
          : await _mergeFrom(dbFile);
      final copied = await _copyFiles(work);
      return ImportSummary(
        tables: tables,
        filesCopied: copied,
        replaced: replace,
        manifest: manifest,
        backupFile: backupFile,
      );
    } finally {
      await _deleteQuietly(work);
    }
  }

  Archive _decode(InputFileStream input) {
    try {
      return ZipDecoder().decodeStream(input);
    } catch (_) {
      throw const ImportException(
        "Ce fichier n'est pas une archive .zip lisible.",
      );
    }
  }

  ArchiveManifest _parseManifest(String text) {
    try {
      final json = jsonDecode(text);
      if (json is Map<String, Object?>) return ArchiveManifest.fromJson(json);
    } catch (_) {
      // Traité ci-dessous.
    }
    throw const ImportException("Le manifeste de l'archive est illisible.");
  }

  Future<void> _extract(File zip, Directory work) async {
    final input = InputFileStream(zip.path);
    try {
      final archive = _decode(input);
      for (final entry in archive.files) {
        if (!entry.isFile) continue;
        final name = entry.name.replaceAll('\\', '/');
        if (!_allowedEntry.hasMatch(name) || name.contains('..')) continue;
        final out = File(
          join(work.path, name.replaceAll('/', AppPaths.separator)),
        );
        await out.parent.create(recursive: true);
        final output = OutputFileStream(out.path);
        try {
          entry.writeContent(output);
        } finally {
          await output.close();
        }
      }
    } finally {
      await input.close();
    }
  }

  /// Version du schéma d'un fichier de base (PRAGMA user_version).
  int _userVersion(File file) {
    try {
      final raw = sqlite.sqlite3.open(
        file.path,
        mode: sqlite.OpenMode.readOnly,
      );
      try {
        final rows = raw.select('PRAGMA user_version');
        return rows.isEmpty ? 0 : (rows.first.values.first as int? ?? 0);
      } finally {
        raw.close();
      }
    } catch (_) {
      throw const ImportException("La base de l'archive est illisible.");
    }
  }

  Future<void> _migrate(File dbFile) async {
    final other = AppDatabase.open(dbFile, initializeDevice: false);
    try {
      await other.customSelect('SELECT 1').get();
    } catch (_) {
      throw const ImportException("La base de l'archive est illisible.");
    } finally {
      await other.close();
    }
  }

  /// Fusion ligne à ligne : une ligne absente est ajoutée ; une ligne présente
  /// est remplacée en entier si la version importée est plus récente.
  Future<Map<String, MergeCounts>> _mergeFrom(File dbFile) async {
    final counts = <String, MergeCounts>{};
    await db.customStatement('ATTACH DATABASE ? AS src', [dbFile.path]);
    try {
      await db.transaction(() async {
        for (final table in db.syncedTables) {
          final name = table.actualTableName;
          final cols = table.$columns.map((c) => '"${c.name}"').join(', ');
          final added = await _scalar(
            'SELECT COUNT(*) AS n FROM src.$name s WHERE s.deleted = 0 '
            'AND NOT EXISTS (SELECT 1 FROM main.$name m WHERE m.id = s.id)',
          );
          final modified = await _scalar(
            'SELECT COUNT(*) AS n FROM src.$name s JOIN main.$name m ON m.id = s.id '
            'WHERE s.updated_at > m.updated_at AND s.deleted = 0',
          );
          final deleted = await _scalar(
            'SELECT COUNT(*) AS n FROM src.$name s JOIN main.$name m ON m.id = s.id '
            'WHERE s.updated_at > m.updated_at AND s.deleted = 1 AND m.deleted = 0',
          );
          await db.customStatement(
            'INSERT INTO main.$name ($cols) SELECT $cols FROM src.$name s '
            'WHERE NOT EXISTS (SELECT 1 FROM main.$name m WHERE m.id = s.id)',
          );
          await db.customStatement(
            'INSERT OR REPLACE INTO main.$name ($cols) SELECT $cols FROM src.$name s '
            'WHERE EXISTS (SELECT 1 FROM main.$name m '
            'WHERE m.id = s.id AND s.updated_at > m.updated_at)',
          );
          counts[name] = MergeCounts(
            added: added,
            modified: modified,
            deleted: deleted,
          );
        }
      });
    } finally {
      await db.customStatement('DETACH DATABASE src');
    }
    _notifyAll();
    return counts;
  }

  /// Remplace toute la collection par le contenu d'une autre base.
  Future<Map<String, MergeCounts>> _replaceFrom(File dbFile) async {
    final counts = <String, MergeCounts>{};
    await db.customStatement('ATTACH DATABASE ? AS src', [dbFile.path]);
    try {
      await db.transaction(() async {
        for (final table in db.syncedTables) {
          final name = table.actualTableName;
          final cols = table.$columns.map((c) => '"${c.name}"').join(', ');
          final before = await _scalar(
            'SELECT COUNT(*) AS n FROM main.$name WHERE deleted = 0',
          );
          final after = await _scalar(
            'SELECT COUNT(*) AS n FROM src.$name WHERE deleted = 0',
          );
          await db.customStatement('DELETE FROM main.$name');
          await db.customStatement(
            'INSERT INTO main.$name ($cols) SELECT $cols FROM src.$name',
          );
          counts[name] = MergeCounts(added: after, deleted: before);
        }
      });
    } finally {
      await db.customStatement('DETACH DATABASE src');
    }
    _notifyAll();
    return counts;
  }

  Future<int> _scalar(String sql) async {
    final row = await db.customSelect(sql).getSingle();
    return row.read<int>('n');
  }

  void _notifyAll() {
    db.notifyUpdates({
      for (final t in db.syncedTables)
        TableUpdate.onTable(t, kind: UpdateKind.update),
    });
  }

  /// Copie les fichiers absents localement ; ceux déjà présents sont gardés.
  Future<int> _copyFiles(Directory work) async {
    var copied = 0;
    for (final folder in AppPaths.exchangedFolders) {
      final source = Directory(join(work.path, folder));
      if (!await source.exists()) continue;
      final target = Directory(join(paths.root.path, folder));
      await target.create(recursive: true);
      await for (final entity in source.list()) {
        if (entity is! File) continue;
        final dest = File(join(target.path, baseName(entity.path)));
        if (await dest.exists()) continue;
        await entity.copy(dest.path);
        copied++;
      }
    }
    return copied;
  }

  // ========================================================== sauvegardes

  /// Copie la base actuelle dans le dossier des sauvegardes et ne garde que
  /// les [keptBackups] plus récentes.
  Future<File> backup({required String reason, DateTime? now}) async {
    final date = now ?? DateTime.now();
    final ms = date.millisecond.toString().padLeft(3, '0');
    final stamp = '${_stamp(date, dateSep: '', timeSep: '', seconds: true)}$ms';
    var file = File(
      join(paths.backups.path, 'collection-$stamp-$reason.sqlite'),
    );
    var n = 2;
    while (await file.exists()) {
      file = File(
        join(paths.backups.path, 'collection-$stamp-$reason-$n.sqlite'),
      );
      n++;
    }
    await paths.backups.create(recursive: true);
    await db.customStatement('VACUUM INTO ?', [file.path]);
    await _pruneBackups();
    return file;
  }

  Future<void> _pruneBackups() async {
    final list = await listBackups();
    for (final b in list.skip(keptBackups)) {
      try {
        await b.file.delete();
      } catch (_) {
        // Fichier verrouillé : sera supprimé la prochaine fois.
      }
    }
  }

  /// Sauvegardes, de la plus récente à la plus ancienne.
  Future<List<BackupInfo>> listBackups() async {
    if (!await paths.backups.exists()) return const [];
    final result = <BackupInfo>[];
    final pattern = RegExp(
      r'^collection-(\d{8})-(\d{6})(\d{3})?-([a-z-]+?)(-\d+)?\.sqlite$',
    );
    await for (final entity in paths.backups.list()) {
      if (entity is! File) continue;
      final m = pattern.firstMatch(baseName(entity.path));
      if (m == null) continue;
      final d = m.group(1)!;
      final t = m.group(2)!;
      final date = DateTime(
        int.parse(d.substring(0, 4)),
        int.parse(d.substring(4, 6)),
        int.parse(d.substring(6, 8)),
        int.parse(t.substring(0, 2)),
        int.parse(t.substring(2, 4)),
        int.parse(t.substring(4, 6)),
        int.parse(m.group(3) ?? '0'),
      );
      result.add(BackupInfo(entity, date, m.group(4)!, await entity.length()));
    }
    result.sort((a, b) {
      final byDate = b.date.compareTo(a.date);
      return byDate != 0 ? byDate : b.file.path.compareTo(a.file.path);
    });
    return result;
  }

  /// Revient à une sauvegarde. La collection actuelle est elle-même
  /// sauvegardée juste avant.
  Future<ImportSummary> restoreBackup(BackupInfo info) async {
    final work = Directory(join(paths.temp.path, 'restore-${Ids.random()}'));
    await work.create(recursive: true);
    try {
      final copy = File(join(work.path, 'collection.sqlite'));
      await info.file.copy(copy.path);
      if (_userVersion(copy) > AppDatabase.currentSchemaVersion) {
        throw const ImportException(
          "Cette sauvegarde vient d'une version plus récente de l'application.",
        );
      }
      final safety = await backup(reason: 'avant-restauration');
      await _migrate(copy);
      final tables = await _replaceFrom(copy);
      return ImportSummary(
        tables: tables,
        filesCopied: 0,
        replaced: true,
        backupFile: safety,
      );
    } finally {
      await _deleteQuietly(work);
    }
  }

  // ================================================================ outils

  static String _stamp(
    DateTime d, {
    required String dateSep,
    required String timeSep,
    bool seconds = false,
  }) {
    String two(int v) => v.toString().padLeft(2, '0');
    final date = '${d.year}$dateSep${two(d.month)}$dateSep${two(d.day)}';
    final time =
        '${two(d.hour)}$timeSep${two(d.minute)}${seconds ? '$timeSep${two(d.second)}' : ''}';
    return '$date-$time';
  }

  static Future<void> _deleteQuietly(Directory dir) async {
    try {
      if (await dir.exists()) await dir.delete(recursive: true);
    } catch (_) {
      // Fichier encore ouvert : sera nettoyé au prochain démarrage.
    }
  }

  /// Vide le dossier temporaire (au démarrage).
  Future<void> cleanTemp() async {
    try {
      if (!await paths.temp.exists()) return;
      final limit = DateTime.now().subtract(const Duration(hours: 1));
      await for (final entity in paths.temp.list()) {
        final stat = await entity.stat();
        if (stat.modified.isBefore(limit)) {
          await entity.delete(recursive: true);
        }
      }
    } catch (_) {
      // Sans importance.
    }
  }

  /// Horodatage courant (pour les tests).
  static int nowMs() => Clock.now();
}
