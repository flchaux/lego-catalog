import 'dart:convert';
import 'dart:io';

import 'package:archive/archive_io.dart';
import 'package:collection_briques/data/clock.dart';
import 'package:collection_briques/data/database.dart';
import 'package:collection_briques/data/ids.dart';
import 'package:collection_briques/data/queries.dart';
import 'package:collection_briques/services/app_paths.dart';
import 'package:collection_briques/services/exchange_service.dart';
import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:flutter_test/flutter_test.dart';

/// Un appareil de test : dossier de données et base.
class Device {
  Device(this.paths, this.db)
    : exchange = ExchangeService(db: db, paths: paths);

  final AppPaths paths;
  final AppDatabase db;
  final ExchangeService exchange;

  static Future<Device> create(Directory root, String name) async {
    final paths = AppPaths(Directory('${root.path}/$name'));
    await paths.ensureFolders();
    final db = AppDatabase.open(paths.collectionDb);
    await db.deviceId();
    return Device(paths, db);
  }

  Future<void> writeFile(String relative, String content) async {
    final f = paths.fileOf(relative);
    await f.parent.create(recursive: true);
    await f.writeAsString(content);
  }
}

List<String> zipEntries(File zip) {
  final input = InputFileStream(zip.path);
  try {
    return ZipDecoder().decodeStream(input).files.map((f) => f.name).toList()
      ..sort();
  } finally {
    input.closeSync();
  }
}

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late Directory root;
  late Device pc;
  late Device phone;
  var now = 1000;

  setUp(() async {
    now = 1000;
    Clock.nowMs = () => now;
    root = await Directory.systemTemp.createTemp('briquotheque_test');
    pc = await Device.create(root, 'pc');
    phone = await Device.create(root, 'phone');
  });

  tearDown(() async {
    await pc.db.close();
    await phone.db.close();
    Clock.nowMs = () => DateTime.now().millisecondsSinceEpoch;
    await root.delete(recursive: true);
  });

  Future<({String setId, String copyId})> seedPc() async {
    final setId = await pc.db.createSet(
      const SetsCompanion(
        setNumber: Value('75192-1'),
        name: Value('Millennium Falcon'),
        source: Value('rebrickable'),
        imagePath: Value('images/falcon.jpg'),
      ),
      id: Ids.catalogSet('75192-1'),
    );
    final copyId = await pc.db.createCopy(
      setId,
      const CopiesCompanion(purchasePriceCents: Value(79999)),
    );
    await pc.writeFile('images/falcon.jpg', 'image officielle');
    await pc.writeFile('photos/p1.jpg', 'photo pc');
    await pc.db.addPhoto(copyId, 'photos/p1.jpg');
    await pc.writeFile('files/notice.pdf', 'notice pdf');
    await pc.db.addAttachment(
      copyId: copyId,
      kind: 'pdf',
      label: 'Notice',
      filePath: 'files/notice.pdf',
      fileSize: 10,
    );
    return (setId: setId, copyId: copyId);
  }

  test(
    "l'archive contient manifeste, base, images et photos ; PDF en option",
    () async {
      await seedPc();
      final light = await pc.exchange.export(
        now: DateTime(2026, 11, 27, 18, 0),
      );
      expect(light.fileName, 'collection-2026-11-27-1800.zip');
      expect(zipEntries(light.file), [
        'collection.sqlite',
        'images/falcon.jpg',
        'manifest.json',
        'photos/p1.jpg',
      ]);
      final manifest = await pc.exchange.readManifest(light.file);
      expect(manifest.schemaVersion, AppDatabase.currentSchemaVersion);
      expect(manifest.pdfIncluded, isFalse);
      expect(manifest.deviceId, await pc.db.deviceId());
      expect(manifest.setCount, 1);
      expect(manifest.copyCount, 1);

      final full = await pc.exchange.export(
        includePdf: true,
        now: DateTime(2026, 11, 27, 18, 5),
      );
      expect(zipEntries(full.file), contains('files/notice.pdf'));
      expect((await pc.exchange.readManifest(full.file)).pdfIncluded, isTrue);
    },
  );

  test('fusion dans les deux sens : ajout, modification, suppression', () async {
    final seeded = await seedPc();

    // PC -> téléphone : tout est ajouté.
    now = 2000;
    var archive = await pc.exchange.export(includePdf: true);
    var summary = await phone.exchange.importArchive(archive.file);
    expect(summary.sets.added, 1);
    expect(summary.copies.added, 1);
    expect(summary.filesCopied, 3);
    expect(await phone.db.getSet(seeded.setId), isNotNull);
    expect(
      await phone.paths.fileOf('photos/p1.jpg').readAsString(),
      'photo pc',
    );
    // Les marques par défaut ne sont pas dupliquées.
    expect((await phone.db.allBrands()).length, defaultBrands.length);

    // Sur le téléphone : modification de l'exemplaire et nouveau set.
    now = 3000;
    await phone.db.updateCopy(
      seeded.copyId,
      const CopiesCompanion(estimatedValueCents: Value(95000)),
    );
    final phoneSet = await phone.db.createSet(
      const SetsCompanion(setNumber: Value('2400'), name: Value('Char Cobi')),
    );
    await phone.db.createCopy(phoneSet, const CopiesCompanion());
    await phone.writeFile('photos/p2.jpg', 'photo téléphone');

    // Sur le PC, plus tôt : suppression de la photo p1.
    now = 2500;
    final photoId = (await pc.db.watchPhotos(seeded.copyId).first).single.id;
    await pc.db.deletePhoto(photoId);

    // Téléphone -> PC.
    now = 4000;
    archive = await phone.exchange.export();
    summary = await pc.exchange.importArchive(archive.file);
    expect(summary.sets.added, 1);
    expect(summary.copies.added, 1);
    expect(summary.copies.modified, 1);
    final pcCopy = await pc.db.getCopy(seeded.copyId);
    expect(pcCopy!.estimatedValueCents, 95000);
    expect(pcCopy.purchasePriceCents, 79999);
    // La suppression faite sur le PC n'est pas annulée par l'ancienne version.
    expect(await pc.db.watchPhotos(seeded.copyId).first, isEmpty);

    // PC -> téléphone : la suppression de la photo arrive sur le téléphone.
    now = 5000;
    archive = await pc.exchange.export();
    summary = await phone.exchange.importArchive(archive.file);
    expect(summary.others.deleted, 1);
    expect(await phone.db.watchPhotos(seeded.copyId).first, isEmpty);

    // Suppression d'un set sur le téléphone, transmise au PC.
    now = 6000;
    await phone.db.deleteSet(phoneSet);
    archive = await phone.exchange.export();
    summary = await pc.exchange.importArchive(archive.file);
    expect(summary.sets.deleted, 1);
    expect(summary.copies.deleted, 1);
    expect(await pc.db.getSet(phoneSet), isNull);
  });

  test('la modification la plus récente gagne, ligne entière', () async {
    final seeded = await seedPc();
    now = 2000;
    await phone.exchange.importArchive((await pc.exchange.export()).file);

    now = 3000;
    await phone.db.updateCopy(
      seeded.copyId,
      const CopiesCompanion(notes: Value('téléphone')),
    );
    now = 4000;
    await pc.db.updateCopy(
      seeded.copyId,
      const CopiesCompanion(notes: Value('pc')),
    );

    // L'ancienne version (téléphone) ne remplace pas la plus récente.
    now = 5000;
    var summary = await pc.exchange.importArchive(
      (await phone.exchange.export()).file,
    );
    expect(summary.copies.modified, 0);
    expect((await pc.db.getCopy(seeded.copyId))!.notes, 'pc');

    // Dans l'autre sens, la version du PC remplace celle du téléphone.
    summary = await phone.exchange.importArchive(
      (await pc.exchange.export()).file,
    );
    expect(summary.copies.modified, 1);
    expect((await phone.db.getCopy(seeded.copyId))!.notes, 'pc');
  });

  test('un fichier déjà présent n\'est pas remplacé', () async {
    await seedPc();
    await phone.writeFile('photos/p1.jpg', 'version locale');
    await phone.exchange.importArchive((await pc.exchange.export()).file);
    expect(
      await phone.paths.fileOf('photos/p1.jpg').readAsString(),
      'version locale',
    );
  });

  test('une archive au schéma plus récent est refusée', () async {
    await seedPc();
    final archive = await pc.exchange.export();
    // Réécrit le manifeste avec un schéma futur.
    final input = InputFileStream(archive.file.path);
    final decoded = ZipDecoder().decodeStream(input);
    final tampered = File('${root.path}/futur.zip');
    final encoder = ZipFileEncoder()..create(tampered.path);
    for (final entry in decoded.files) {
      if (entry.name == 'manifest.json') {
        final json = jsonDecode(utf8.decode(entry.readBytes()!)) as Map;
        json['schema_version'] = 99;
        encoder.addArchiveFile(
          ArchiveFile.string('manifest.json', jsonEncode(json)),
        );
      } else {
        encoder.addArchiveFile(
          ArchiveFile.bytes(entry.name, entry.readBytes()!),
        );
      }
    }
    await encoder.close();
    await input.close();
    await expectLater(
      phone.exchange.importArchive(tampered),
      throwsA(isA<ImportException>()),
    );
    // Rien n'a été modifié, aucune sauvegarde créée.
    expect(await phone.db.allSets(), isEmpty);
    expect(await phone.exchange.listBackups(), isEmpty);
  });

  test('un fichier qui n\'est pas une archive est refusé', () async {
    final bad = File('${root.path}/pas-une-archive.zip');
    await bad.writeAsString('bonjour');
    await expectLater(
      phone.exchange.importArchive(bad),
      throwsA(isA<ImportException>()),
    );
  });

  test(
    'sauvegarde avant import, 5 conservées, retour à la précédente',
    () async {
      await seedPc();
      final archive = await pc.exchange.export();
      for (var i = 0; i < 7; i++) {
        await phone.exchange.backup(
          reason: 'import',
          now: DateTime(2026, 1, 1, 10, 0, i),
        );
      }
      expect((await phone.exchange.listBackups()).length, 5);

      // Import : une sauvegarde de la collection vide est faite avant.
      final summary = await phone.exchange.importArchive(archive.file);
      expect(summary.backupFile, isNotNull);
      expect(await phone.db.allSets(), hasLength(1));
      final backups = await phone.exchange.listBackups();
      expect(backups.length, 5);
      expect(backups.first.file.path, summary.backupFile!.path);

      // Retour à la sauvegarde précédente : la collection redevient vide.
      await phone.exchange.restoreBackup(backups.first);
      expect(await phone.db.allSets(), isEmpty);
      // Une sauvegarde « avant restauration » a été ajoutée.
      expect(
        (await phone.exchange.listBackups()).first.reason,
        'avant-restauration',
      );
    },
  );

  test('remplacer toute la collection', () async {
    await seedPc();
    final local = await phone.db.createSet(
      const SetsCompanion(setNumber: Value('1-1'), name: Value('Local')),
    );
    final summary = await phone.exchange.importArchive(
      (await pc.exchange.export()).file,
      replace: true,
    );
    expect(summary.replaced, isTrue);
    expect(await phone.db.getSet(local), isNull);
    expect(await phone.db.allSets(), hasLength(1));
    // L'identifiant de l'appareil n'est pas remplacé.
    expect(await phone.db.deviceId(), isNot(await pc.db.deviceId()));
  });
}
