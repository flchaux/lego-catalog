import 'dart:io';
import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';

import '../services/app_paths.dart';
import '../services/files_service.dart';
import 'common.dart';

/// Remet un fichier produit par l'application à l'utilisateur :
/// - sur PC, boîte « Enregistrer sous » ;
/// - sur téléphone, partage (Drive, e-mail...) ou enregistrement.
Future<void> deliverFile(
  BuildContext context, {
  required AppPaths paths,
  required String fileName,
  required Uint8List bytes,
  required String mimeType,
  String? title,
}) async {
  try {
    if (Platform.isAndroid) {
      final choice = await showModalBottomSheet<String>(
        context: context,
        showDragHandle: true,
        builder: (context) => SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.share_outlined),
                title: const Text('Partager…'),
                subtitle: const Text(
                  'Drive, e-mail, messagerie, autre appareil',
                ),
                onTap: () => Navigator.pop(context, 'share'),
              ),
              ListTile(
                leading: const Icon(Icons.save_alt_outlined),
                title: const Text('Enregistrer sur le téléphone…'),
                onTap: () => Navigator.pop(context, 'save'),
              ),
            ],
          ),
        ),
      );
      if (choice == null) return;
      if (choice == 'share') {
        final file = File(join(paths.temp.path, fileName));
        await file.writeAsBytes(bytes, flush: true);
        await FilesService.share(file, mimeType: mimeType, title: title);
        return;
      }
    }
    final saved = await FilesService.saveSmallFile(
      fileName: fileName,
      bytes: bytes,
      mimeType: mimeType,
      dialogTitle: title,
    );
    if (saved && context.mounted) showMessage(context, 'Fichier enregistré.');
  } catch (e) {
    if (context.mounted) {
      showMessage(
        context,
        "Impossible d'enregistrer le fichier : $e",
        error: true,
      );
    }
  }
}
