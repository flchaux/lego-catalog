import 'dart:io';
import 'dart:isolate';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:file_picker/file_picker.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:http/http.dart' as http;
import 'package:image/image.dart' as img;
import 'package:open_filex/open_filex.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/ids.dart';
import 'api_exception.dart';
import 'app_paths.dart';

/// Fichier rangé dans le dossier de l'application.
class StoredFile {
  const StoredFile(this.relativePath, this.size);

  /// Chemin relatif enregistré en base (`files/<uuid>.pdf`).
  final String relativePath;
  final int size;
}

/// Photos, images, pièces jointes et ouverture des fichiers.
class FilesService {
  FilesService(this.paths);

  final AppPaths paths;

  /// Plus grand côté d'une photo, en pixels.
  static const int maxPhotoSide = 2000;
  static const int jpegQuality = 85;

  static bool get isAndroid => Platform.isAndroid;
  static bool get isWindows => Platform.isWindows;

  // ================================================================ photos

  /// Réduit une photo (2000 pixels de côté au plus, JPEG) et la range dans
  /// photos/. Renvoie le chemin relatif.
  Future<String> importPhoto(String sourcePath) =>
      _importReduced(sourcePath, 'photos');

  /// Image officielle choisie à la main pour un set (rangée dans images/).
  Future<String> importSetImage(String sourcePath) =>
      _importReduced(sourcePath, 'images');

  Future<String> _importReduced(String sourcePath, String folder) async {
    final bytes = await reduceImageFile(sourcePath);
    final relative = '$folder/${Ids.random()}.jpg';
    await paths.fileOf(relative).writeAsBytes(bytes, flush: true);
    return relative;
  }

  /// Réduit une image : bibliothèque native sur Android, bibliothèque image
  /// (pur Dart, dans un isolat) sur Windows.
  Future<Uint8List> reduceImageFile(String sourcePath) async {
    if (Platform.isAndroid || Platform.isIOS) {
      try {
        final target = await _nativeTargetSide(sourcePath);
        final out = await FlutterImageCompress.compressWithFile(
          sourcePath,
          minWidth: target,
          minHeight: target,
          quality: jpegQuality,
          format: CompressFormat.jpeg,
        );
        if (out != null && out.isNotEmpty) return out;
      } catch (_) {
        // Repli sur la réduction en pur Dart ci-dessous.
      }
    }
    final input = await File(sourcePath).readAsBytes();
    return Isolate.run(() => reduceImageBytes(input));
  }

  /// flutter_image_compress réduit l'image jusqu'à ce que son plus petit côté
  /// atteigne la valeur donnée. On la calcule pour que le plus grand côté
  /// fasse au plus [maxPhotoSide], quelle que soit l'orientation.
  Future<int> _nativeTargetSide(String path) async {
    try {
      final buffer = await ui.ImmutableBuffer.fromFilePath(path);
      final descriptor = await ui.ImageDescriptor.encoded(buffer);
      final w = descriptor.width;
      final h = descriptor.height;
      descriptor.dispose();
      buffer.dispose();
      final longSide = math.max(w, h);
      final shortSide = math.min(w, h);
      if (longSide <= maxPhotoSide) return shortSide;
      return (maxPhotoSide * shortSide / longSide).round();
    } catch (_) {
      return 1500;
    }
  }

  // ======================================================= pièces jointes

  /// Copie un fichier choisi par l'utilisateur dans files/.
  Future<StoredFile> importAttachment(PlatformFile picked) async {
    final ext = (picked.extension ?? extensionOf(picked.name)).toLowerCase();
    final relative = 'files/${Ids.random()}${ext.isEmpty ? '' : '.$ext'}';
    final dest = paths.fileOf(relative);
    await copyPicked(picked, dest);
    return StoredFile(relative, await dest.length());
  }

  /// Copie le contenu d'un fichier choisi (chemin local ou contenu Android).
  static Future<void> copyPicked(PlatformFile picked, File dest) async {
    final path = picked.path;
    if (path != null && await File(path).exists()) {
      await File(path).copy(dest.path);
      return;
    }
    final sink = dest.openWrite();
    try {
      await sink.addStream(picked.readAsByteStream());
    } finally {
      await sink.close();
    }
  }

  /// Télécharge une image (officielle) dans images/ et renvoie son chemin.
  Future<String> downloadImage(http.Client client, String url) async {
    final response = await client
        .get(Uri.parse(url))
        .timeout(const Duration(seconds: 60));
    if (response.statusCode != 200 || response.bodyBytes.isEmpty) {
      throw ApiException(
        'Image indisponible (${response.statusCode}).',
        statusCode: response.statusCode,
      );
    }
    var ext = extensionOf(Uri.parse(url).path);
    if (!const ['jpg', 'jpeg', 'png', 'webp', 'gif'].contains(ext)) {
      ext = 'jpg';
    }
    final relative = 'images/${Ids.random()}.$ext';
    await paths.fileOf(relative).writeAsBytes(response.bodyBytes, flush: true);
    return relative;
  }

  /// Le fichier d'un chemin relatif existe-t-il sur cet appareil ?
  bool exists(String? relativePath) =>
      relativePath != null &&
      relativePath.isNotEmpty &&
      paths.fileOf(relativePath).existsSync();

  // ============================================================ ouverture

  /// Ouvre un fichier de l'application avec le programme habituel.
  /// Renvoie un message d'erreur, ou null si tout s'est bien passé.
  Future<String?> openRelative(String relativePath) =>
      openPath(paths.absolute(relativePath));

  Future<String?> openPath(String absolutePath) async {
    if (!await File(absolutePath).exists() &&
        !await Directory(absolutePath).exists()) {
      return 'Fichier introuvable sur cet appareil.';
    }
    try {
      if (Platform.isWindows) {
        await Process.start('explorer.exe', [absolutePath]);
        return null;
      }
      final result = await OpenFilex.open(absolutePath);
      return switch (result.type) {
        ResultType.done => null,
        ResultType.noAppToOpen =>
          'Aucune application installée ne sait ouvrir ce fichier.',
        ResultType.fileNotFound => 'Fichier introuvable sur cet appareil.',
        ResultType.permissionDenied => 'Autorisation refusée.',
        ResultType.error => "Impossible d'ouvrir le fichier.",
      };
    } catch (e) {
      return "Impossible d'ouvrir le fichier : $e";
    }
  }

  /// Ouvre un dossier du PC dans l'explorateur Windows.
  Future<String?> openFolder(String absolutePath) async {
    if (!await Directory(absolutePath).exists()) {
      return 'Ce dossier n\'existe pas (ou plus) sur ce PC.';
    }
    try {
      await Process.start('explorer.exe', [absolutePath]);
      return null;
    } catch (e) {
      return "Impossible d'ouvrir le dossier : $e";
    }
  }

  /// Ouvre une adresse web dans le navigateur.
  static Future<String?> openUrl(String url) async {
    var text = url.trim();
    if (text.isEmpty) return 'Adresse vide.';
    if (!text.contains('://')) text = 'https://$text';
    final uri = Uri.tryParse(text);
    if (uri == null) return 'Adresse invalide.';
    try {
      final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
      return ok ? null : "Impossible d'ouvrir cette adresse.";
    } catch (_) {
      return "Impossible d'ouvrir cette adresse.";
    }
  }

  // ======================================================= enregistrement

  /// Propose de partager (Android) un fichier produit par l'application.
  static Future<void> share(
    File file, {
    String? mimeType,
    String? title,
  }) async {
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: mimeType)],
        title: title,
        subject: title,
      ),
    );
  }

  /// Boîte « Enregistrer sous » pour un petit fichier (CSV, XML).
  /// Renvoie vrai si le fichier a été enregistré.
  static Future<bool> saveSmallFile({
    required String fileName,
    required Uint8List bytes,
    String mimeType = 'application/octet-stream',
    String? dialogTitle,
  }) async {
    final uri = await FilePicker.saveFile(
      fileName: fileName,
      bytes: bytes,
      mimeType: mimeType,
      dialogTitle: dialogTitle,
    );
    if (uri == null) return false;
    // Sous Windows, certaines versions renvoient seulement le chemin choisi :
    // on écrit alors le fichier nous-mêmes.
    if (uri.scheme == 'file') {
      final f = File(uri.toFilePath());
      if (!await f.exists() || await f.length() != bytes.length) {
        await f.writeAsBytes(bytes, flush: true);
      }
    }
    return true;
  }

  /// Copie un fichier (éventuellement gros) dans un dossier choisi sur le PC.
  /// Renvoie le chemin du fichier enregistré, ou null si annulé.
  static Future<String?> saveToChosenFolder(
    File file,
    String fileName, {
    String? dialogTitle,
  }) async {
    final folder = await pickFolderPath(dialogTitle: dialogTitle);
    if (folder == null) return null;
    final target = join(folder, fileName);
    await file.copy(target);
    return target;
  }
}

/// Choix d'un dossier sur le PC. Renvoie son chemin, ou null si annulé.
Future<String?> pickFolderPath({String? dialogTitle}) async {
  final uri = await FilePicker.pickDirectory(dialogTitle: dialogTitle);
  if (uri == null) return null;
  return uri.scheme == 'file' ? uri.toFilePath() : uri.toString();
}

/// Réduction d'une image en pur Dart : orientation EXIF appliquée, plus
/// grand côté ramené à [maxSide] pixels, encodage JPEG.
Uint8List reduceImageBytes(
  Uint8List input, {
  int maxSide = FilesService.maxPhotoSide,
  int quality = FilesService.jpegQuality,
}) {
  final decoded = img.decodeImage(input);
  if (decoded == null) {
    throw const FormatException('Format d\'image non reconnu.');
  }
  var image = img.bakeOrientation(decoded);
  final longSide = math.max(image.width, image.height);
  if (longSide > maxSide) {
    image = image.width >= image.height
        ? img.copyResize(
            image,
            width: maxSide,
            interpolation: img.Interpolation.average,
          )
        : img.copyResize(
            image,
            height: maxSide,
            interpolation: img.Interpolation.average,
          );
  }
  return img.encodeJpg(image, quality: quality);
}
