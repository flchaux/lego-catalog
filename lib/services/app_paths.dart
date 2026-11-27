import 'dart:io';

import 'package:path_provider/path_provider.dart';

/// Dossiers et fichiers de l'application.
///
/// Tout est rangé sous un dossier de données propre à l'application. La base
/// ne contient que des chemins relatifs à ce dossier (`photos/<uuid>.jpg`).
class AppPaths {
  AppPaths(this.root);

  /// Dossier de données de l'application.
  final Directory root;

  /// Dossier de données sur l'appareil (AppData sous Windows, dossier privé
  /// de l'application sous Android).
  static Future<AppPaths> resolve() async {
    final dir = await getApplicationSupportDirectory();
    final paths = AppPaths(dir);
    await paths.ensureFolders();
    return paths;
  }

  static String get separator => Platform.pathSeparator;

  /// Sous-dossiers échangés dans l'archive d'export.
  static const List<String> exchangedFolders = ['images', 'photos', 'files'];

  Directory get images => _dir('images');
  Directory get photos => _dir('photos');
  Directory get files => _dir('files');
  Directory get backups => _dir('backups');

  /// Cache non exporté (images des pièces d'inventaire).
  Directory get cache => _dir('cache');

  /// Fichiers temporaires (export, import).
  Directory get temp => _dir('tmp');

  File get collectionDb => File(join(root.path, 'collection.sqlite'));
  File get catalogDb => File(join(root.path, 'catalog.sqlite'));
  File get settingsFile => File(join(root.path, 'settings.json'));

  Directory _dir(String name) => Directory(join(root.path, name));

  Future<void> ensureFolders() async {
    for (final d in [images, photos, files, backups, cache, temp]) {
      await d.create(recursive: true);
    }
  }

  /// Chemin absolu d'un chemin relatif enregistré en base.
  String absolute(String relativePath) =>
      join(root.path, relativePath.replaceAll('/', separator));

  File fileOf(String relativePath) => File(absolute(relativePath));
}

/// Assemble des morceaux de chemin avec le séparateur du système.
String join(String a, String b, [String? c, String? d]) {
  final parts = [a, b, ?c, ?d];
  final sep = Platform.pathSeparator;
  final buffer = StringBuffer();
  for (var i = 0; i < parts.length; i++) {
    var part = parts[i];
    if (i > 0) {
      while (part.startsWith('/') || part.startsWith(sep)) {
        part = part.substring(1);
      }
      final current = buffer.toString();
      if (!current.endsWith('/') && !current.endsWith(sep)) buffer.write(sep);
    }
    buffer.write(part);
  }
  return buffer.toString();
}

/// Nom de fichier d'un chemin (dernier élément).
String baseName(String path) {
  final normalized = path.replaceAll('\\', '/');
  final i = normalized.lastIndexOf('/');
  return i < 0 ? normalized : normalized.substring(i + 1);
}

/// Extension en minuscules, sans le point (pdf), ou chaîne vide.
String extensionOf(String path) {
  final name = baseName(path);
  final i = name.lastIndexOf('.');
  if (i <= 0 || i == name.length - 1) return '';
  return name.substring(i + 1).toLowerCase();
}
