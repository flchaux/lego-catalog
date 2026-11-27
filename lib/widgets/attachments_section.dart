import 'package:drift/drift.dart' show Value;
import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../app/format.dart';
import '../app/providers.dart';
import '../data/database.dart';
import '../data/enums.dart';
import '../data/queries.dart';
import '../services/app_paths.dart';
import '../services/files_service.dart';
import 'common.dart';

/// Liens et documents d'un set ou d'un exemplaire (nombre illimité).
class AttachmentsSection extends ConsumerWidget {
  const AttachmentsSection({super.key, this.setId, this.copyId})
    : assert(setId != null || copyId != null);

  final String? setId;
  final String? copyId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final list = setId != null
        ? ref.watch(setAttachmentsProvider(setId!))
        : ref.watch(copyAttachmentsProvider(copyId!));
    final items = list.value ?? const <AttachmentEntry>[];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < items.length; i++)
          _AttachmentTile(
            item: items[i],
            onMove: (delta) {
              final ids = [for (final a in items) a.id];
              final j = i + delta;
              if (j < 0 || j >= ids.length) return;
              final tmp = ids[i];
              ids[i] = ids[j];
              ids[j] = tmp;
              ref.read(databaseProvider).reorderAttachments(ids);
            },
            isFirst: i == 0,
            isLast: i == items.length - 1,
          ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              OutlinedButton.icon(
                icon: const Icon(Icons.link),
                label: const Text('Ajouter un lien'),
                onPressed: () => _addLink(context, ref),
              ),
              OutlinedButton.icon(
                icon: const Icon(Icons.attach_file),
                label: const Text('Ajouter un PDF ou un document'),
                onPressed: () => _addFile(context, ref),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _addLink(BuildContext context, WidgetRef ref) async {
    final result = await showDialog<_LinkData>(
      context: context,
      builder: (_) => const _LinkDialog(),
    );
    if (result == null) return;
    await ref
        .read(databaseProvider)
        .addAttachment(
          setId: setId,
          copyId: copyId,
          kind: result.kind.code,
          label: result.label,
          url: result.url,
        );
  }

  Future<void> _addFile(BuildContext context, WidgetRef ref) async {
    try {
      final files = await FilePicker.pickFiles(
        dialogTitle: 'Choisir un fichier',
      );
      if (files.isEmpty) return;
      final db = ref.read(databaseProvider);
      final service = ref.read(filesServiceProvider);
      for (final picked in files) {
        final stored = await service.importAttachment(picked);
        final ext = extensionOf(picked.name);
        final kind = switch (ext) {
          'pdf' => AttachmentKind.pdf,
          'mp4' || 'mov' || 'avi' || 'mkv' || 'webm' => AttachmentKind.video,
          _ => AttachmentKind.document,
        };
        var label = picked.name;
        final dot = label.lastIndexOf('.');
        if (dot > 0) label = label.substring(0, dot);
        await db.addAttachment(
          setId: setId,
          copyId: copyId,
          kind: kind.code,
          label: label,
          filePath: stored.relativePath,
          fileSize: stored.size,
        );
      }
      if (context.mounted) {
        showMessage(
          context,
          files.length > 1
              ? '${files.length} fichiers ajoutés.'
              : 'Fichier ajouté.',
        );
      }
    } catch (e) {
      if (context.mounted) {
        showMessage(context, 'Fichier non ajouté : $e', error: true);
      }
    }
  }
}

class _AttachmentTile extends ConsumerWidget {
  const _AttachmentTile({
    required this.item,
    required this.onMove,
    required this.isFirst,
    required this.isLast,
  });

  final AttachmentEntry item;
  final void Function(int delta) onMove;
  final bool isFirst;
  final bool isLast;

  IconData get _icon => switch (AttachmentKind.of(item.kind)) {
    AttachmentKind.lien => Icons.link,
    AttachmentKind.pdf => Icons.picture_as_pdf_outlined,
    AttachmentKind.video => Icons.smart_display_outlined,
    AttachmentKind.document => Icons.description_outlined,
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final files = ref.watch(filesServiceProvider);
    final isFile = item.filePath != null && item.filePath!.isNotEmpty;
    final present = !isFile || files.exists(item.filePath);
    final subtitle = isFile
        ? (present
              ? [
                  AttachmentKind.of(item.kind).label,
                  formatBytes(item.fileSize),
                ].where((t) => t.isNotEmpty).join(' · ')
              : 'Fichier absent sur cet appareil (non inclus dans l\'échange)')
        : (item.url ?? '');
    return ListTile(
      leading: Icon(_icon),
      title: Text(item.label.isEmpty ? '(sans libellé)' : item.label),
      subtitle: Text(subtitle, maxLines: 1, overflow: TextOverflow.ellipsis),
      enabled: present,
      onTap: () async {
        final error = isFile
            ? await files.openRelative(item.filePath!)
            : await FilesService.openUrl(item.url ?? '');
        if (error != null && context.mounted) {
          showMessage(context, error, error: true);
        }
      },
      trailing: PopupMenuButton<String>(
        onSelected: (v) async {
          final db = ref.read(databaseProvider);
          switch (v) {
            case 'rename':
              final label = await promptText(
                context,
                title: 'Libellé',
                initial: item.label,
              );
              if (label != null) {
                await db.updateAttachment(
                  item.id,
                  AttachmentsCompanion(label: Value(label.trim())),
                );
              }
            case 'up':
              onMove(-1);
            case 'down':
              onMove(1);
            case 'delete':
              final ok = await confirm(
                context,
                title: 'Supprimer ?',
                message: '« ${item.label} » sera retiré de la fiche.',
                confirmLabel: 'Supprimer',
                destructive: true,
              );
              if (ok) await db.deleteAttachment(item.id);
          }
        },
        itemBuilder: (context) => [
          const PopupMenuItem(
            value: 'rename',
            child: Text('Modifier le libellé'),
          ),
          if (!isFirst) const PopupMenuItem(value: 'up', child: Text('Monter')),
          if (!isLast)
            const PopupMenuItem(value: 'down', child: Text('Descendre')),
          const PopupMenuItem(value: 'delete', child: Text('Supprimer')),
        ],
      ),
    );
  }
}

class _LinkData {
  const _LinkData(this.kind, this.label, this.url);

  final AttachmentKind kind;
  final String label;
  final String url;
}

class _LinkDialog extends StatefulWidget {
  const _LinkDialog();

  @override
  State<_LinkDialog> createState() => _LinkDialogState();
}

class _LinkDialogState extends State<_LinkDialog> {
  final _label = TextEditingController();
  final _url = TextEditingController();
  AttachmentKind _kind = AttachmentKind.lien;
  String? _error;

  @override
  void dispose() {
    _label.dispose();
    _url.dispose();
    super.dispose();
  }

  void _submit() {
    var url = _url.text.trim();
    if (url.isEmpty) {
      setState(() => _error = "L'adresse est obligatoire");
      return;
    }
    if (!url.contains('://')) url = 'https://$url';
    final label = _label.text.trim().isEmpty
        ? (Uri.tryParse(url)?.host ?? url)
        : _label.text.trim();
    Navigator.pop(context, _LinkData(_kind, label, url));
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Ajouter un lien'),
      content: SizedBox(
        width: 420,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SegmentedButton<AttachmentKind>(
              segments: const [
                ButtonSegment(value: AttachmentKind.lien, label: Text('Lien')),
                ButtonSegment(
                  value: AttachmentKind.video,
                  label: Text('Vidéo'),
                ),
                ButtonSegment(
                  value: AttachmentKind.pdf,
                  label: Text('PDF en ligne'),
                ),
              ],
              selected: {_kind},
              onSelectionChanged: (v) => setState(() => _kind = v.first),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _label,
              autofocus: true,
              decoration: const InputDecoration(
                labelText: 'Libellé',
                hintText: 'ex. Notice officielle, vidéo de montage',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _url,
              keyboardType: TextInputType.url,
              decoration: InputDecoration(
                labelText: 'Adresse',
                hintText: 'https://…',
                errorText: _error,
              ),
              onSubmitted: (_) => _submit(),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Annuler'),
        ),
        FilledButton(onPressed: _submit, child: const Text('Ajouter')),
      ],
    );
  }
}
