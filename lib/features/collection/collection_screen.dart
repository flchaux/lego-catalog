import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/collection_view.dart';
import '../../app/format.dart';
import '../../app/navigation.dart';
import '../../app/providers.dart';
import '../../app/version.dart';
import '../../data/enums.dart';
import '../../services/csv_export.dart';
import '../../widgets/common.dart';
import '../../widgets/deliver_file.dart';
import '../../widgets/images.dart';
import '../ajout/add_set_screen.dart';
import '../reglages/settings_screen.dart';
import 'filter_sheet.dart';

/// Liste de la collection.
class CollectionScreen extends ConsumerStatefulWidget {
  const CollectionScreen({super.key});

  @override
  ConsumerState<CollectionScreen> createState() => _CollectionScreenState();
}

class _CollectionScreenState extends ConsumerState<CollectionScreen> {
  final _search = TextEditingController();

  @override
  void initState() {
    super.initState();
    _search.text = ref.read(filterProvider).query;
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  Future<void> _openAdd() async {
    final setId = await Navigator.of(
      context,
      rootNavigator: true,
    ).push<String>(MaterialPageRoute(builder: (_) => const AddSetScreen()));
    if (setId != null && mounted) openSet(context, ref, setId);
  }

  void _openSettings() {
    Navigator.of(
      context,
      rootNavigator: true,
    ).push(MaterialPageRoute<void>(builder: (_) => const SettingsScreen()));
  }

  Future<void> _exportCsv(CollectionView view) async {
    final sets = [for (final i in view.items) i.set];
    final copies = {for (final i in view.items) i.set.id: i.copies};
    final missing = ref.read(missingTotalsProvider).value ?? const {};
    final bytes = buildCollectionCsv(
      sets,
      copies,
      missingByCopy: missing,
      includePcFolder: !Platform.isAndroid,
    );
    final now = DateTime.now();
    String two(int v) => v.toString().padLeft(2, '0');
    await deliverFile(
      context,
      paths: ref.read(appPathsProvider),
      fileName: 'collection-${now.year}-${two(now.month)}-${two(now.day)}.csv',
      bytes: bytes,
      mimeType: 'text/csv',
      title: 'Export de la collection en CSV',
    );
  }

  @override
  Widget build(BuildContext context) {
    final view = ref.watch(collectionViewProvider);
    final settings = ref.watch(settingsProvider);
    final filter = ref.watch(filterProvider);
    final downloads = ref.watch(downloadProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(appName),
        actions: [
          IconButton(
            tooltip: settings.gridView
                ? 'Afficher en liste'
                : 'Afficher en grille',
            icon: Icon(
              settings.gridView
                  ? Icons.view_list_outlined
                  : Icons.grid_view_outlined,
            ),
            onPressed: () => ref
                .read(settingsProvider.notifier)
                .change((s) => s.copyWith(gridView: !s.gridView)),
          ),
          _SortMenu(settings.sortField, settings.sortAscending),
          PopupMenuButton<String>(
            tooltip: 'Plus',
            onSelected: (v) {
              final current = view.value;
              if (v == 'csv' && current != null) _exportCsv(current);
              if (v == 'settings') _openSettings();
            },
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: 'csv',
                child: ListTile(
                  leading: Icon(Icons.table_view_outlined),
                  title: Text('Exporter la liste en CSV'),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
              PopupMenuItem(
                value: 'settings',
                child: ListTile(
                  leading: Icon(Icons.settings_outlined),
                  title: Text('Réglages'),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ],
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openAdd,
        icon: const Icon(Icons.add),
        label: const Text('Ajouter un set'),
      ),
      body: Column(
        children: [
          if (downloads.running)
            Column(
              children: [
                const LinearProgressIndicator(minHeight: 2),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
                  child: Text(
                    downloads.status ?? 'Téléchargements…',
                    style: theme.textTheme.bodySmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _search,
                    decoration: InputDecoration(
                      hintText: 'Rechercher un numéro ou un nom',
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon: filter.query.isEmpty
                          ? null
                          : IconButton(
                              tooltip: 'Effacer',
                              icon: const Icon(Icons.close),
                              onPressed: () {
                                _search.clear();
                                ref.read(filterProvider.notifier).setQuery('');
                              },
                            ),
                    ),
                    onChanged: (v) =>
                        ref.read(filterProvider.notifier).setQuery(v),
                  ),
                ),
                const SizedBox(width: 8),
                Badge(
                  isLabelVisible: filter.activeCount > 0,
                  label: Text('${filter.activeCount}'),
                  child: IconButton.filledTonal(
                    tooltip: 'Filtres',
                    icon: const Icon(Icons.filter_list),
                    onPressed: () {
                      final current = view.value;
                      if (current != null) showFilterSheet(context, current);
                    },
                  ),
                ),
              ],
            ),
          ),
          _StatusBar(
            selected: settings.statusFilter,
            counts: view.value?.statusCounts,
          ),
          Expanded(
            child: view.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('Erreur : $e')),
              data: (v) => _body(context, v, settings.gridView, filter),
            ),
          ),
        ],
      ),
    );
  }

  Widget _body(
    BuildContext context,
    CollectionView v,
    bool grid,
    CollectionFilter filter,
  ) {
    if (v.totalSets == 0) {
      return EmptyState(
        icon: Icons.widgets_outlined,
        title: 'Ta collection est vide',
        message:
            'Ajoute un premier set, ou importe l\'archive exportée depuis un '
            'autre appareil (Réglages).',
        actions: [
          FilledButton.icon(
            onPressed: _openAdd,
            icon: const Icon(Icons.add),
            label: const Text('Ajouter un set'),
          ),
          OutlinedButton.icon(
            onPressed: _openSettings,
            icon: const Icon(Icons.settings_outlined),
            label: const Text('Réglages'),
          ),
        ],
      );
    }
    final hasCriteria = filter.activeCount > 0 || filter.query.isNotEmpty;
    return Column(
      children: [
        _Totals(view: v),
        if (filter.activeCount > 0) _ActiveFilters(filter: filter),
        Expanded(
          child: v.items.isEmpty
              ? EmptyState(
                  icon: Icons.search_off,
                  title: 'Aucun set ne correspond',
                  message: hasCriteria
                      ? 'Modifie la recherche ou les filtres.'
                      : 'Aucun set avec ce statut.',
                  actions: [
                    if (hasCriteria)
                      OutlinedButton(
                        onPressed: () {
                          _search.clear();
                          ref
                              .read(filterProvider.notifier)
                              .set(const CollectionFilter());
                        },
                        child: const Text(
                          'Effacer la recherche et les filtres',
                        ),
                      ),
                  ],
                )
              : grid
              ? _Grid(items: v.items)
              : _List(items: v.items),
        ),
      ],
    );
  }
}

class _SortMenu extends ConsumerWidget {
  const _SortMenu(this.field, this.ascending);

  final String field;
  final bool ascending;

  static const fields = {
    'numero': 'Numéro',
    'nom': 'Nom',
    'annee': 'Année',
    'pieces': 'Nombre de pièces',
    'ajout': "Date d'ajout",
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return PopupMenuButton<String>(
      tooltip: 'Trier',
      icon: const Icon(Icons.sort),
      onSelected: (v) {
        final notifier = ref.read(settingsProvider.notifier);
        if (v == '_order') {
          notifier.change((s) => s.copyWith(sortAscending: !s.sortAscending));
        } else {
          notifier.change((s) => s.copyWith(sortField: v));
        }
      },
      itemBuilder: (context) => [
        for (final e in fields.entries)
          CheckedPopupMenuItem(
            value: e.key,
            checked: e.key == field,
            child: Text(e.value),
          ),
        const PopupMenuDivider(),
        PopupMenuItem(
          value: '_order',
          child: ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(
              ascending ? Icons.arrow_upward : Icons.arrow_downward,
            ),
            title: Text(ascending ? 'Ordre croissant' : 'Ordre décroissant'),
          ),
        ),
      ],
    );
  }
}

class _StatusBar extends ConsumerWidget {
  const _StatusBar({required this.selected, required this.counts});

  final String selected;
  final Map<CopyStatus, int>? counts;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Sur un écran étroit, les nombres sont omis pour que tout tienne.
        final narrow = constraints.maxWidth < 520;
        String label(CopyStatus s) {
          final n = counts?[s];
          return n == null || narrow ? s.plural : '${s.plural} ($n)';
        }

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          child: SizedBox(
            width: double.infinity,
            child: SegmentedButton<String>(
              showSelectedIcon: false,
              style: ButtonStyle(
                visualDensity: VisualDensity.compact,
                padding: WidgetStatePropertyAll(
                  EdgeInsets.symmetric(horizontal: narrow ? 4 : 12),
                ),
              ),
              segments: [
                for (final s in CopyStatus.values)
                  ButtonSegment(
                    value: s.code,
                    label: Text(label(s), maxLines: 1, softWrap: false),
                  ),
                const ButtonSegment(value: 'tous', label: Text('Tous')),
              ],
              selected: {selected},
              onSelectionChanged: (v) => ref
                  .read(settingsProvider.notifier)
                  .change((s) => s.copyWith(statusFilter: v.first)),
            ),
          ),
        );
      },
    );
  }
}

class _Totals extends StatelessWidget {
  const _Totals({required this.view});

  final CollectionView view;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final setCount = view.items.length;
    final parts = <String>[
      plural(setCount, 'set'),
      if (view.copyCount != setCount) plural(view.copyCount, 'exemplaire'),
      plural(view.pieces, 'pièce'),
      'Achat ${formatEuros(view.purchaseCents)}',
      'Estimé ${formatEuros(view.estimatedCents)}',
    ];
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.fromLTRB(12, 4, 12, 4),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: theme.colorScheme.secondaryContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        parts.join('  ·  '),
        style: theme.textTheme.bodyMedium?.copyWith(
          color: theme.colorScheme.onSecondaryContainer,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class _ActiveFilters extends ConsumerWidget {
  const _ActiveFilters({required this.filter});

  final CollectionFilter filter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.read(filterProvider.notifier);
    final chips = <Widget>[
      if (filter.brand != null)
        InputChip(
          label: Text(filter.brand!),
          onDeleted: () => notifier.set(filter.copyWith(brand: null)),
        ),
      if (filter.theme != null)
        InputChip(
          label: Text(filter.theme!),
          onDeleted: () => notifier.set(filter.copyWith(theme: null)),
        ),
      for (final code in filter.conditions)
        InputChip(
          label: Text(fromCode(SetCondition.values, code)?.label ?? code),
          onDeleted: () => notifier.set(
            filter.copyWith(conditions: {...filter.conditions}..remove(code)),
          ),
        ),
      if (filter.yearFrom != null || filter.yearTo != null)
        InputChip(
          label: Text(
            filter.yearFrom == filter.yearTo
                ? '${filter.yearFrom}'
                : '${filter.yearFrom ?? '…'} – ${filter.yearTo ?? '…'}',
          ),
          onDeleted: () =>
              notifier.set(filter.copyWith(yearFrom: null, yearTo: null)),
        ),
      TextButton(
        onPressed: notifier.clearCriteria,
        child: const Text('Tout effacer'),
      ),
    ];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          for (final c in chips)
            Padding(padding: const EdgeInsets.only(right: 6), child: c),
        ],
      ),
    );
  }
}

class _List extends ConsumerWidget {
  const _List({required this.items});

  final List<CollectionItem> items;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(selectedSetProvider);
    final wide = isWide(context);
    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 96, top: 4),
      itemCount: items.length,
      itemBuilder: (context, i) {
        final item = items[i];
        return _SetTile(
          item: item,
          selected: wide && item.set.id == selected,
          onTap: () => openSet(context, ref, item.set.id),
        );
      },
    );
  }
}

class _SetTile extends StatelessWidget {
  const _SetTile({
    required this.item,
    required this.selected,
    required this.onTap,
  });

  final CollectionItem item;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final s = item.set;
    final details = [
      ?s.theme,
      if (s.year != null) '${s.year}',
      if (item.conditionLabel.isNotEmpty) item.conditionLabel,
    ].join(' · ');
    final value = item.copies.fold<int>(
      0,
      (sum, c) => sum + (c.estimatedValueCents ?? 0),
    );
    return ListTile(
      selected: selected,
      selectedTileColor: theme.colorScheme.primaryContainer.withValues(
        alpha: 0.5,
      ),
      onTap: onTap,
      leading: SetThumbnail(set: s, photo: item.photo),
      title: Text(
        [s.setNumber, s.name].where((t) => t.isNotEmpty).join(' · '),
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (details.isNotEmpty)
            Text(details, maxLines: 1, overflow: TextOverflow.ellipsis),
          if (item.missing > 0)
            Text(
              plural(item.missing, 'pièce manquante', 'pièces manquantes'),
              style: TextStyle(color: theme.colorScheme.error),
            ),
        ],
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (item.copies.length > 1)
            Badge(
              label: Text('×${item.copies.length}'),
              backgroundColor: theme.colorScheme.secondary,
            ),
          if (value > 0)
            Text(formatEuros(value), style: theme.textTheme.bodySmall),
        ],
      ),
    );
  }
}

class _Grid extends ConsumerWidget {
  const _Grid({required this.items});

  final List<CollectionItem> items;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(selectedSetProvider);
    final wide = isWide(context);
    final theme = Theme.of(context);
    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(12, 4, 12, 96),
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 200,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 0.78,
      ),
      itemCount: items.length,
      itemBuilder: (context, i) {
        final item = items[i];
        final s = item.set;
        final isSelected = wide && s.id == selected;
        return Card(
          elevation: isSelected ? 4 : 1,
          color: isSelected ? theme.colorScheme.primaryContainer : null,
          child: InkWell(
            onTap: () => openSet(context, ref, s.id),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, c) => Container(
                      color: Colors.white,
                      padding: const EdgeInsets.all(6),
                      child: LocalImage(
                        (s.imagePath?.isNotEmpty ?? false)
                            ? s.imagePath
                            : item.photo?.filePath,
                        fit: BoxFit.contain,
                        cacheWidth:
                            (c.maxWidth *
                                    MediaQuery.devicePixelRatioOf(context))
                                .round(),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(8, 6, 8, 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        s.setNumber,
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: theme.colorScheme.primary,
                        ),
                        maxLines: 1,
                      ),
                      Text(
                        s.name,
                        style: theme.textTheme.bodyMedium,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (item.copies.length > 1 || item.missing > 0)
                        Text(
                          [
                            if (item.copies.length > 1)
                              '${item.copies.length} exemplaires',
                            if (item.missing > 0) '${item.missing} manquantes',
                          ].join(' · '),
                          style: theme.textTheme.bodySmall,
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
