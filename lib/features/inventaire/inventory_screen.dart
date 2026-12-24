import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/services.dart' show Clipboard, ClipboardData;
import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/format.dart';
import '../../app/providers.dart';
import '../../data/database.dart';
import '../../data/queries.dart';
import '../../services/bricklink.dart';
import '../../widgets/common.dart';
import '../../widgets/deliver_file.dart';
import '../../widgets/images.dart';
import 'inventory_sort.dart';

/// Inventaire d'un set et pièces manquantes d'un exemplaire.
class InventoryScreen extends ConsumerStatefulWidget {
  const InventoryScreen({super.key, required this.setId, required this.copyId});

  final String setId;
  final String copyId;

  @override
  ConsumerState<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends ConsumerState<InventoryScreen> {
  bool _onlyMissing = false;
  String _query = '';

  Future<void> _download(SetEntry set) async {
    final settings = ref.read(settingsProvider);
    if (!settings.hasRebrickableKey) {
      showMessage(
        context,
        "Saisis d'abord ta clé API Rebrickable dans les Réglages.",
        error: true,
      );
      return;
    }
    final report = await ref
        .read(downloadProvider.notifier)
        .run(onlySetId: set.id);
    if (!mounted || report == null) return;
    if (report.offline) {
      showMessage(
        context,
        'Pas de connexion : réessaie plus tard.',
        error: true,
      );
    } else if (report.problems.isNotEmpty) {
      showMessage(context, report.problems.join(' '), error: true);
    }
  }

  Future<void> _export(
    SetEntry set,
    List<SetPartEntry> parts,
    List<MissingPartEntry> missing,
  ) async {
    final list = buildWantedList(parts, missing);
    if (list.itemCount == 0 && list.unmapped.isEmpty) {
      showMessage(context, 'Aucune pièce manquante à exporter.');
      return;
    }
    final choice = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Wanted List BrickLink'),
        content: Text(
          '${plural(list.itemCount, 'référence')} à commander. Sur BrickLink : '
          'Want > Upload, puis colle le texte copié ou choisis le fichier XML.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          OutlinedButton.icon(
            onPressed: () => Navigator.pop(context, 'copy'),
            icon: const Icon(Icons.copy),
            label: const Text('Copier le texte'),
          ),
          FilledButton.icon(
            onPressed: () => Navigator.pop(context, 'file'),
            icon: const Icon(Icons.save_alt),
            label: const Text('Fichier XML'),
          ),
        ],
      ),
    );
    if (choice == null || !mounted) return;
    if (choice == 'copy') {
      await Clipboard.setData(ClipboardData(text: list.xml));
      if (mounted) {
        showMessage(context, 'Wanted List copiée dans le presse-papiers.');
      }
    } else {
      final name =
          'wanted-list-${set.setNumber.isEmpty ? 'set' : set.setNumber}.xml';
      await deliverFile(
        context,
        paths: ref.read(appPathsProvider),
        fileName: name,
        bytes: Uint8List.fromList(utf8.encode(list.xml)),
        mimeType: 'application/xml',
        title: 'Wanted List BrickLink',
      );
    }
    if (list.unmapped.isNotEmpty && mounted) {
      await showDialog<void>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Pièces sans référence BrickLink'),
          content: SizedBox(
            width: 420,
            child: ListView(
              shrinkWrap: true,
              children: [
                const Text(
                  "Ces pièces n'ont pas de correspondance BrickLink connue : "
                  'elles ne sont pas dans la Wanted List, à commander à part.',
                ),
                const SizedBox(height: 12),
                for (final u in list.unmapped)
                  Text(
                    '• ${u.quantity} × ${u.part.partName} (${u.part.partNum}, ${u.part.colorName})',
                  ),
              ],
            ),
          ),
          actions: [
            FilledButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Compris'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final set = ref.watch(setProvider(widget.setId)).value;
    final parts =
        ref.watch(setPartsProvider(widget.setId)).value ??
        const <SetPartEntry>[];
    final missing =
        ref.watch(missingPartsProvider(widget.copyId)).value ??
        const <MissingPartEntry>[];
    final downloads = ref.watch(downloadProvider);
    final theme = Theme.of(context);

    final missingByKey = {
      for (final m in missing)
        partKey(m.partNum, m.colorId, m.isSpare): m.quantity,
    };
    final sort = InventorySort.of(ref.watch(settingsProvider).inventorySort);
    final totalParts = parts
        .where((p) => !p.isSpare)
        .fold<int>(0, (s, p) => s + p.quantity);
    final totalMissing = missing.fold<int>(0, (s, m) => s + m.quantity);
    final items = buildInventoryList(
      parts: parts,
      missingByKey: missingByKey,
      sort: sort,
      query: _query,
      onlyMissing: _onlyMissing,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text('Inventaire${set == null ? '' : ' · ${set.setNumber}'}'),
        actions: [
          if (parts.isNotEmpty)
            PopupMenuButton<InventorySort>(
              tooltip: 'Trier',
              icon: const Icon(Icons.sort),
              onSelected: (v) => ref
                  .read(settingsProvider.notifier)
                  .change((s) => s.copyWith(inventorySort: v.code)),
              itemBuilder: (_) => [
                for (final option in InventorySort.values)
                  CheckedPopupMenuItem(
                    value: option,
                    checked: option == sort,
                    child: Text(option.label),
                  ),
              ],
            ),
          if (parts.isNotEmpty)
            PopupMenuButton<String>(
              onSelected: (v) async {
                if (v == 'reset') {
                  final ok = await confirm(
                    context,
                    title: 'Tout remettre à zéro ?',
                    message: 'Les quantités manquantes de cet exemplaire seront effacées.',
                    confirmLabel: 'Remettre à zéro',
                    destructive: true,
                  );
                  if (ok) {
                    await ref
                        .read(databaseProvider)
                        .clearMissing(widget.copyId);
                  }
                }
                if (v == 'reload' && set != null) {
                  await ref
                      .read(databaseProvider)
                      .updateSet(
                        set.id,
                        const SetsCompanion(inventoryLoaded: Value(false)),
                      );
                  if (mounted) await _download(set);
                }
              },
              itemBuilder: (_) => const [
                PopupMenuItem(
                  value: 'reset',
                  child: Text('Remettre les manquantes à zéro'),
                ),
                PopupMenuItem(
                  value: 'reload',
                  child: Text("Retélécharger l'inventaire"),
                ),
              ],
            ),
        ],
      ),
      floatingActionButton: totalMissing > 0 && set != null
          ? FloatingActionButton.extended(
              onPressed: () => _export(set, parts, missing),
              icon: const Icon(Icons.shopping_cart_outlined),
              label: const Text('Wanted List BrickLink'),
            )
          : null,
      body: set == null
          ? const Center(child: CircularProgressIndicator())
          : parts.isEmpty
          ? EmptyState(
              icon: Icons.inventory_2_outlined,
              title: set.inventoryLoaded
                  ? "Rebrickable n'a pas d'inventaire pour ce set."
                  : "L'inventaire n'est pas encore téléchargé",
              message: set.inventoryLoaded
                  ? null
                  : 'Il se télécharge depuis Rebrickable (clé API à saisir dans les '
                        'Réglages), puis reste disponible sans connexion.',
              actions: [
                if (!set.inventoryLoaded)
                  FilledButton.icon(
                    onPressed: downloads.running ? null : () => _download(set),
                    icon: downloads.running
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.download),
                    label: const Text("Télécharger l'inventaire"),
                  ),
              ],
            )
          : Column(
              children: [
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.fromLTRB(12, 8, 12, 4),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: totalMissing > 0
                        ? theme.colorScheme.errorContainer
                        : theme.colorScheme.secondaryContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '${plural(totalParts, 'pièce')} · '
                    '${totalMissing == 0 ? 'aucune manquante' : plural(totalMissing, 'manquante')}'
                    ' · tri ${sort.shortLabel}',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 4, 12, 4),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          decoration: const InputDecoration(
                            hintText: 'Chercher une pièce, une couleur',
                            prefixIcon: Icon(Icons.search),
                          ),
                          onChanged: (v) => setState(() => _query = v),
                        ),
                      ),
                      const SizedBox(width: 8),
                      FilterChip(
                        label: const Text('Manquantes'),
                        selected: _onlyMissing,
                        onSelected: (v) => setState(() => _onlyMissing = v),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.only(bottom: 96),
                    itemCount: items.length,
                    itemBuilder: (context, i) => switch (items[i]) {
                      final InventoryHeader h when h.isSection => SectionTitle(
                        h.title,
                      ),
                      final InventoryHeader h => _ColorHeader(header: h),
                      final InventoryPartItem item => _PartRow(
                        part: item.part,
                        missing: item.missing,
                        onChanged: (value) => ref
                            .read(databaseProvider)
                            .setMissing(widget.copyId, item.part, value),
                      ),
                    },
                  ),
                ),
              ],
            ),
    );
  }
}

/// Titre d'un groupe de couleur (tri par couleur).
class _ColorHeader extends StatelessWidget {
  const _ColorHeader({required this.header});

  final InventoryHeader header;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final quantity = header.quantity;
    return Container(
      color: theme.colorScheme.surfaceContainerHigh,
      padding: const EdgeInsets.fromLTRB(16, 6, 16, 6),
      child: Row(
        children: [
          ColorDot(header.colorRgb, size: 16),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              header.title,
              style: theme.textTheme.titleSmall,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (quantity != null)
            Text(
              plural(quantity, 'pièce'),
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
        ],
      ),
    );
  }
}

class _PartRow extends StatelessWidget {
  const _PartRow({
    required this.part,
    required this.missing,
    required this.onChanged,
  });

  final SetPartEntry part;
  final int missing;
  final void Function(int value) onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListTile(
      leading: PartImage(
        url: part.imageUrl,
        size: 52,
        fallback: Center(child: ColorDot(part.colorRgb, size: 28)),
      ),
      title: Text(part.partName, maxLines: 2, overflow: TextOverflow.ellipsis),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ColorDot(part.colorRgb),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  part.colorName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          Text('Réf. ${part.partNum} · prévue(s) : ${part.quantity}'),
        ],
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            tooltip: 'Une de moins',
            icon: const Icon(Icons.remove_circle_outline),
            onPressed: missing > 0 ? () => onChanged(missing - 1) : null,
          ),
          SizedBox(
            width: 28,
            child: Text(
              '$missing',
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium?.copyWith(
                color: missing > 0 ? theme.colorScheme.error : null,
                fontWeight: missing > 0 ? FontWeight.bold : null,
              ),
            ),
          ),
          IconButton(
            tooltip: 'Une manquante de plus',
            icon: const Icon(Icons.add_circle_outline),
            onPressed: missing < part.quantity
                ? () => onChanged(missing + 1)
                : null,
          ),
        ],
      ),
    );
  }
}
