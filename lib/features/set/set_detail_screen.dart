import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/format.dart';
import '../../app/providers.dart';
import '../../data/database.dart';
import '../../data/enums.dart';
import '../../data/queries.dart';
import '../../services/bricklink.dart';
import '../../services/download_service.dart';
import '../../services/files_service.dart';
import '../../widgets/attachments_section.dart';
import '../../widgets/common.dart';
import '../../widgets/images.dart';
import '../exemplaire/copy_screen.dart';
import 'set_form_screen.dart';

/// Fiche d'un set : données catalogue, exemplaires, pièces jointes.
class SetDetailScreen extends ConsumerWidget {
  const SetDetailScreen({
    super.key,
    required this.setId,
    this.embedded = false,
  });

  final String setId;

  /// Affichée à droite de la liste (PC).
  final bool embedded;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final setAsync = ref.watch(setProvider(setId));
    return setAsync.when(
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, _) => Scaffold(body: Center(child: Text('Erreur : $e'))),
      data: (set) {
        if (set == null) {
          return Scaffold(
            appBar: AppBar(automaticallyImplyLeading: !embedded),
            body: const EmptyState(
              icon: Icons.delete_outline,
              title: "Ce set n'est plus dans la collection.",
            ),
          );
        }
        return _SetDetail(set: set, embedded: embedded);
      },
    );
  }
}

class _SetDetail extends ConsumerWidget {
  const _SetDetail({required this.set, required this.embedded});

  final SetEntry set;
  final bool embedded;

  Future<void> _delete(BuildContext context, WidgetRef ref) async {
    final ok = await confirm(
      context,
      title: 'Supprimer ce set ?',
      message:
          'La fiche « ${set.name} », ses exemplaires, photos et pièces jointes '
          'seront supprimés de la collection, sur cet appareil puis sur les '
          'autres après échange.',
      confirmLabel: 'Supprimer',
      destructive: true,
    );
    if (!ok) return;
    await ref.read(databaseProvider).deleteSet(set.id);
    if (!context.mounted) return;
    if (embedded) {
      ref.read(selectedSetProvider.notifier).select(null);
    } else {
      Navigator.of(context).pop();
    }
    showMessage(context, 'Set supprimé.');
  }

  Future<void> _refresh(BuildContext context, WidgetRef ref) async {
    final db = ref.read(databaseProvider);
    await db.updateSet(
      set.id,
      SetsCompanion(
        inventoryLoaded: const Value(false),
        bricksetChecked: const Value(false),
        imageUrl: set.imagePath == null || set.imagePath!.isEmpty
            ? Value(set.imageUrl)
            : const Value.absent(),
      ),
    );
    final report = await ref
        .read(downloadProvider.notifier)
        .run(onlySetId: set.id);
    if (!context.mounted) return;
    if (report == null) {
      showMessage(context, 'Des téléchargements sont déjà en cours.');
    } else if (report.offline) {
      showMessage(
        context,
        'Pas de connexion : nouvel essai plus tard.',
        error: true,
      );
    } else if (report.problems.isNotEmpty) {
      showMessage(context, report.problems.join(' '), error: true);
    } else {
      showMessage(context, 'Fiche mise à jour.');
    }
  }

  Future<void> _addCopy(BuildContext context, WidgetRef ref) async {
    final status = await showDialog<CopyStatus>(
      context: context,
      builder: (context) => SimpleDialog(
        title: const Text('Nouvel exemplaire'),
        children: [
          for (final s in CopyStatus.values)
            SimpleDialogOption(
              onPressed: () => Navigator.pop(context, s),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Text(s.label),
              ),
            ),
        ],
      ),
    );
    if (status == null) return;
    final copyId = await ref
        .read(collectionActionsProvider)
        .addCopy(set.id, status: status);
    if (!context.mounted) return;
    Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => CopyScreen(copyId: copyId)));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final copies = ref.watch(copiesOfSetProvider(set.id)).value ?? const [];
    final missing = ref.watch(missingTotalsProvider).value ?? const {};
    final settings = ref.watch(settingsProvider);
    final downloads = ref.watch(downloadProvider);
    final paths = ref.watch(appPathsProvider);
    final isLego = set.brand.toLowerCase() == 'lego';
    final hasImage = set.imagePath != null && set.imagePath!.isNotEmpty;

    final pendingImage = DownloadService.needsImage(set);
    final pendingInventory = DownloadService.needsInventory(set);
    final pendingText = [
      if (pendingImage) "l'image",
      if (pendingInventory && settings.hasRebrickableKey) "l'inventaire",
    ];

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: !embedded || Navigator.of(context).canPop(),
        title: Text(set.setNumber.isEmpty ? set.name : set.setNumber),
        actions: [
          IconButton(
            tooltip: 'Modifier la fiche',
            icon: const Icon(Icons.edit_outlined),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => SetFormScreen(existing: set),
              ),
            ),
          ),
          PopupMenuButton<String>(
            onSelected: (v) async {
              switch (v) {
                case 'refresh':
                  await _refresh(context, ref);
                case 'rebrickable':
                  final error = await FilesService.openUrl(
                    rebrickableSetUrl(set.setNumber).toString(),
                  );
                  if (error != null && context.mounted) {
                    showMessage(context, error, error: true);
                  }
                case 'delete':
                  await _delete(context, ref);
              }
            },
            itemBuilder: (context) => [
              if (isLego)
                const PopupMenuItem(
                  value: 'refresh',
                  child: Text('Retélécharger image, inventaire et description'),
                ),
              if (isLego && set.setNumber.isNotEmpty)
                const PopupMenuItem(
                  value: 'rebrickable',
                  child: Text('Voir sur Rebrickable'),
                ),
              const PopupMenuItem(
                value: 'delete',
                child: Text('Supprimer ce set'),
              ),
            ],
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 40),
        children: [
          if (hasImage)
            GestureDetector(
              onTap: () => FullScreenImagePage.open(
                context,
                paths.fileOf(set.imagePath!),
                title: set.name,
              ),
              child: Container(
                color: Colors.white,
                height: 260,
                padding: const EdgeInsets.all(12),
                child: LocalImage(set.imagePath, fit: BoxFit.contain),
              ),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(set.name, style: theme.textTheme.headlineSmall),
                const SizedBox(height: 4),
                Text(
                  [
                    set.brand,
                    set.setNumber,
                  ].where((t) => t.isNotEmpty).join(' · '),
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          if (pendingText.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Card(
                color: theme.colorScheme.tertiaryContainer,
                child: ListTile(
                  leading: downloads.running
                      ? const SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.cloud_download_outlined),
                  title: Text(
                    'En attente de connexion : ${pendingText.join(' et ')}.',
                  ),
                  trailing: TextButton(
                    onPressed: downloads.running
                        ? null
                        : () => ref
                              .read(downloadProvider.notifier)
                              .run(onlySetId: set.id),
                    child: const Text('Télécharger'),
                  ),
                ),
              ),
            ),
          const SizedBox(height: 8),
          InfoLine('Thème', set.theme),
          InfoLine('Sous-thème', set.subtheme),
          InfoLine('Année', set.year?.toString()),
          InfoLine(
            'Pièces',
            set.pieceCount == null ? null : formatInt(set.pieceCount),
          ),
          InfoLine('Minifigs', set.minifigCount?.toString()),
          InfoLine('Fiche', SetSource.of(set.source).label),
          InfoLine(
            'Ajouté le',
            formatTimestamp(set.createdAt).split(' à ').first,
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Wrap(
              spacing: 12,
              runSpacing: 8,
              children: [
                if (isLego && set.setNumber.isNotEmpty)
                  OutlinedButton.icon(
                    icon: const Icon(Icons.open_in_new),
                    label: const Text('Voir sur BrickLink'),
                    onPressed: () async {
                      final error = await FilesService.openUrl(
                        bricklinkSetUrl(set.setNumber).toString(),
                      );
                      if (error != null && context.mounted) {
                        showMessage(context, error, error: true);
                      }
                    },
                  ),
                FilledButton.tonalIcon(
                  icon: const Icon(Icons.add),
                  label: const Text('Ajouter un exemplaire'),
                  onPressed: () => _addCopy(context, ref),
                ),
              ],
            ),
          ),
          if (set.description != null &&
              set.description!.trim().isNotEmpty) ...[
            const SectionTitle('Description'),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SelectableText(
                set.description!,
                style: theme.textTheme.bodyMedium,
              ),
            ),
          ],
          SectionTitle('Exemplaires (${copies.length})'),
          if (copies.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text('Aucun exemplaire.'),
            ),
          for (final c in copies)
            _CopyCard(
              copy: c,
              index: copies.indexOf(c) + 1,
              missing: missing[c.id] ?? 0,
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => CopyScreen(copyId: c.id),
                ),
              ),
            ),
          const SectionTitle('Liens et documents du set'),
          AttachmentsSection(setId: set.id),
        ],
      ),
    );
  }
}

class _CopyCard extends StatelessWidget {
  const _CopyCard({
    required this.copy,
    required this.index,
    required this.missing,
    required this.onTap,
  });

  final CopyEntry copy;
  final int index;
  final int missing;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final status = CopyStatus.of(copy.status);
    final condition = fromCode(SetCondition.values, copy.condition)?.label;
    final lines = <String>[
      [
        ?condition,
        if (copy.purchasePriceCents != null)
          'acheté ${formatEuros(copy.purchasePriceCents)}',
        if (copy.purchaseDate != null) 'le ${formatIsoDate(copy.purchaseDate)}',
      ].join(' · '),
      if (copy.estimatedValueCents != null)
        'Valeur estimée : ${formatEuros(copy.estimatedValueCents)}',
      if (copy.storageLocation != null && copy.storageLocation!.isNotEmpty)
        'Rangement : ${copy.storageLocation}',
    ].where((l) => l.isNotEmpty).toList();
    final color = switch (status) {
      CopyStatus.possede => theme.colorScheme.primaryContainer,
      CopyStatus.souhaite => theme.colorScheme.tertiaryContainer,
      CopyStatus.vendu => theme.colorScheme.surfaceContainerHighest,
    };
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Card(
        child: ListTile(
          onTap: onTap,
          leading: CircleAvatar(backgroundColor: color, child: Text('$index')),
          title: Row(
            children: [
              Text(status.label),
              if (missing > 0) ...[
                const SizedBox(width: 8),
                Text(
                  plural(missing, 'pièce manquante', 'pièces manquantes'),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.error,
                  ),
                ),
              ],
            ],
          ),
          subtitle: lines.isEmpty ? null : Text(lines.join('\n')),
          trailing: const Icon(Icons.chevron_right),
        ),
      ),
    );
  }
}
