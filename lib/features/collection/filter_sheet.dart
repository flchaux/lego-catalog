import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/collection_view.dart';
import '../../app/providers.dart';
import '../../data/enums.dart';

/// Ouvre le panneau des filtres (marque, thème, état, année).
Future<void> showFilterSheet(BuildContext context, CollectionView view) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (context) => _FilterSheet(view: view),
  );
}

class _FilterSheet extends ConsumerWidget {
  const _FilterSheet({required this.view});

  final CollectionView view;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filter = ref.watch(filterProvider);
    final notifier = ref.read(filterProvider.notifier);
    final theme = Theme.of(context);
    final years = view.years;

    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          20,
          0,
          20,
          20 + MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Filtres', style: theme.textTheme.titleLarge),
            const SizedBox(height: 16),
            DropdownButtonFormField<String?>(
              initialValue: view.brands.contains(filter.brand)
                  ? filter.brand
                  : null,
              decoration: const InputDecoration(labelText: 'Marque'),
              items: [
                const DropdownMenuItem(value: null, child: Text('Toutes')),
                for (final b in view.brands)
                  DropdownMenuItem(value: b, child: Text(b)),
              ],
              onChanged: (v) => notifier.set(filter.copyWith(brand: v)),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String?>(
              initialValue: view.themes.contains(filter.theme)
                  ? filter.theme
                  : null,
              isExpanded: true,
              decoration: const InputDecoration(labelText: 'Thème'),
              items: [
                const DropdownMenuItem(value: null, child: Text('Tous')),
                for (final t in view.themes)
                  DropdownMenuItem(
                    value: t,
                    child: Text(t, overflow: TextOverflow.ellipsis),
                  ),
              ],
              onChanged: (v) => notifier.set(filter.copyWith(theme: v)),
            ),
            const SizedBox(height: 16),
            Text('État du set', style: theme.textTheme.titleSmall),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final c in SetCondition.values)
                  FilterChip(
                    label: Text(c.label),
                    selected: filter.conditions.contains(c.code),
                    onSelected: (on) {
                      final next = {...filter.conditions};
                      on ? next.add(c.code) : next.remove(c.code);
                      notifier.set(filter.copyWith(conditions: next));
                    },
                  ),
              ],
            ),
            const SizedBox(height: 16),
            Text('Année de sortie', style: theme.textTheme.titleSmall),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<int?>(
                    initialValue: years.contains(filter.yearFrom)
                        ? filter.yearFrom
                        : null,
                    decoration: const InputDecoration(labelText: 'De'),
                    items: [
                      const DropdownMenuItem(value: null, child: Text('—')),
                      for (final y in years.reversed)
                        DropdownMenuItem(value: y, child: Text('$y')),
                    ],
                    onChanged: (v) =>
                        notifier.set(filter.copyWith(yearFrom: v)),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DropdownButtonFormField<int?>(
                    initialValue: years.contains(filter.yearTo)
                        ? filter.yearTo
                        : null,
                    decoration: const InputDecoration(labelText: 'À'),
                    items: [
                      const DropdownMenuItem(value: null, child: Text('—')),
                      for (final y in years)
                        DropdownMenuItem(value: y, child: Text('$y')),
                    ],
                    onChanged: (v) => notifier.set(filter.copyWith(yearTo: v)),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                TextButton(
                  onPressed: filter.activeCount == 0
                      ? null
                      : notifier.clearCriteria,
                  child: const Text('Effacer les filtres'),
                ),
                const Spacer(),
                FilledButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Fermer'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
