import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../data/database.dart';
import '../../data/queries.dart';
import '../../widgets/common.dart';
import '../../widgets/images.dart';

/// Photos d'un exemplaire : ajout (appareil photo ou fichiers), ordre,
/// suppression. Les photos sont réduites à 2000 pixels de côté.
class PhotosSection extends ConsumerStatefulWidget {
  const PhotosSection({super.key, required this.copyId});

  final String copyId;

  @override
  ConsumerState<PhotosSection> createState() => _PhotosSectionState();
}

class _PhotosSectionState extends ConsumerState<PhotosSection> {
  int _busy = 0;

  Future<void> _import(List<String> sources) async {
    if (sources.isEmpty) return;
    setState(() => _busy += sources.length);
    final files = ref.read(filesServiceProvider);
    final db = ref.read(databaseProvider);
    var failed = 0;
    for (final source in sources) {
      try {
        final relative = await files.importPhoto(source);
        await db.addPhoto(widget.copyId, relative);
      } catch (_) {
        failed++;
      } finally {
        if (mounted) setState(() => _busy--);
      }
    }
    if (failed > 0 && mounted) {
      showMessage(
        context,
        failed == 1
            ? "Une photo n'a pas pu être ajoutée."
            : '$failed photos n\'ont pas pu être ajoutées.',
        error: true,
      );
    }
  }

  Future<void> _takePhoto() async {
    try {
      final picked = await ImagePicker().pickImage(source: ImageSource.camera);
      if (picked != null) await _import([picked.path]);
    } catch (e) {
      if (mounted) {
        showMessage(context, 'Appareil photo indisponible : $e', error: true);
      }
    }
  }

  Future<void> _choosePhotos() async {
    try {
      if (Platform.isAndroid) {
        final picked = await ImagePicker().pickMultiImage();
        await _import([for (final p in picked) p.path]);
      } else {
        final files = await FilePicker.pickFiles(
          type: FileType.image,
          dialogTitle: 'Choisir des photos',
        );
        await _import([
          for (final f in files)
            if (f.path != null) f.path!,
        ]);
      }
    } catch (e) {
      if (mounted) {
        showMessage(context, 'Photos non ajoutées : $e', error: true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final photos =
        ref.watch(photosProvider(widget.copyId)).value ?? const <PhotoEntry>[];
    final paths = ref.watch(appPathsProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (photos.isNotEmpty || _busy > 0)
          SizedBox(
            height: 132,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: photos.length + (_busy > 0 ? 1 : 0),
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, i) {
                if (i >= photos.length) {
                  return const SizedBox(
                    width: 120,
                    child: Center(child: CircularProgressIndicator()),
                  );
                }
                final photo = photos[i];
                return _PhotoThumb(
                  photo: photo,
                  onOpen: () => FullScreenImagePage.open(
                    context,
                    paths.fileOf(photo.filePath),
                    title: 'Photo ${i + 1} / ${photos.length}',
                  ),
                  onMove: (delta) {
                    final ids = [for (final p in photos) p.id];
                    final j = i + delta;
                    if (j < 0 || j >= ids.length) return;
                    final tmp = ids[i];
                    ids[i] = ids[j];
                    ids[j] = tmp;
                    ref.read(databaseProvider).reorderPhotos(ids);
                  },
                  canMoveLeft: i > 0,
                  canMoveRight: i < photos.length - 1,
                  onDelete: () async {
                    final ok = await confirm(
                      context,
                      title: 'Supprimer cette photo ?',
                      message: 'La photo sera retirée de cet exemplaire.',
                      confirmLabel: 'Supprimer',
                      destructive: true,
                    );
                    if (ok) {
                      await ref.read(databaseProvider).deletePhoto(photo.id);
                    }
                  },
                );
              },
            ),
          ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              if (Platform.isAndroid)
                OutlinedButton.icon(
                  icon: const Icon(Icons.photo_camera_outlined),
                  label: const Text('Prendre une photo'),
                  onPressed: _takePhoto,
                ),
              OutlinedButton.icon(
                icon: const Icon(Icons.add_photo_alternate_outlined),
                label: Text(
                  Platform.isAndroid
                      ? 'Choisir dans la galerie'
                      : 'Ajouter des photos',
                ),
                onPressed: _choosePhotos,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _PhotoThumb extends StatelessWidget {
  const _PhotoThumb({
    required this.photo,
    required this.onOpen,
    required this.onMove,
    required this.onDelete,
    required this.canMoveLeft,
    required this.canMoveRight,
  });

  final PhotoEntry photo;
  final VoidCallback onOpen;
  final void Function(int delta) onMove;
  final VoidCallback onDelete;
  final bool canMoveLeft;
  final bool canMoveRight;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 120,
      child: Stack(
        children: [
          Positioned.fill(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: InkWell(
                onTap: onOpen,
                child: LocalImage(
                  photo.filePath,
                  fit: BoxFit.cover,
                  cacheWidth: (120 * MediaQuery.devicePixelRatioOf(context))
                      .round(),
                ),
              ),
            ),
          ),
          Positioned(
            right: 0,
            top: 0,
            child: Material(
              color: Colors.black45,
              shape: const CircleBorder(),
              child: PopupMenuButton<String>(
                iconColor: Colors.white,
                iconSize: 18,
                padding: EdgeInsets.zero,
                onSelected: (v) {
                  if (v == 'left') onMove(-1);
                  if (v == 'right') onMove(1);
                  if (v == 'delete') onDelete();
                },
                itemBuilder: (_) => [
                  if (canMoveLeft)
                    const PopupMenuItem(
                      value: 'left',
                      child: Text('Déplacer vers la gauche'),
                    ),
                  if (canMoveRight)
                    const PopupMenuItem(
                      value: 'right',
                      child: Text('Déplacer vers la droite'),
                    ),
                  const PopupMenuItem(
                    value: 'delete',
                    child: Text('Supprimer'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
