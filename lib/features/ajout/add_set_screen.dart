import 'dart:async';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/format.dart';
import '../../app/providers.dart';
import '../../data/catalog_database.dart';
import '../../data/database.dart';
import '../../data/enums.dart';
import '../../data/queries.dart';
import '../../services/api_exception.dart';
import '../../services/brickset_api.dart';
import '../../widgets/common.dart';
import '../../widgets/images.dart';
import '../reglages/catalog_update.dart';
import '../set/set_form_screen.dart';
import 'scan_screen.dart';

/// Ajout d'un set : recherche dans le catalogue par numéro ou nom, scan du
/// code-barres (téléphone), ou saisie manuelle. Renvoie l'identifiant de la
/// fiche créée ou complétée.
class AddSetScreen extends ConsumerStatefulWidget {
  const AddSetScreen({super.key});

  @override
  ConsumerState<AddSetScreen> createState() => _AddSetScreenState();
}

class _AddSetScreenState extends ConsumerState<AddSetScreen> {
  final _query = TextEditingController();
  Timer? _debounce;
  List<CatalogHit> _hits = const [];
  bool _searching = false;

  /// Code-barres scanné en attente d'association avec un set.
  String? _pendingBarcode;

  @override
  void dispose() {
    _debounce?.cancel();
    _query.dispose();
    super.dispose();
  }

  void _onQuery(String text) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 250), () => _search(text));
  }

  Future<void> _search(String text) async {
    if (text.trim().isEmpty) {
      setState(() => _hits = const []);
      return;
    }
    setState(() => _searching = true);
    final hits = await ref.read(catalogDbProvider).search(text);
    if (!mounted) return;
    setState(() {
      _hits = hits;
      _searching = false;
    });
  }

  Future<void> _manual() async {
    final number = _query.text.trim();
    final looksLikeNumber = RegExp(r'^[0-9][0-9a-zA-Z-]*$').hasMatch(number);
    final setId = await Navigator.of(context).push<String>(
      MaterialPageRoute(
        builder: (_) =>
            SetFormScreen(initialNumber: looksLikeNumber ? number : null),
      ),
    );
    if (setId != null && mounted) Navigator.of(context).pop(setId);
  }

  Future<void> _choose(CatalogHit hit) async {
    final actions = ref.read(collectionActionsProvider);
    final existing = await actions.existingCatalogSet(hit.setNum);
    final existingCopies = existing == null
        ? 0
        : (await ref.read(databaseProvider).copiesOfSet(existing.id)).length;
    if (!mounted) return;
    final status = await showModalBottomSheet<CopyStatus>(
      context: context,
      showDragHandle: true,
      builder: (context) => _AddSheet(hit: hit, existingCopies: existingCopies),
    );
    if (status == null || !mounted) return;
    final result = await actions.addFromCatalog(hit, status: status);
    final code = _pendingBarcode;
    if (code != null) {
      await ref.read(databaseProvider).rememberBarcode(code, hit.setNum);
      _pendingBarcode = null;
    }
    // Image, inventaire et description : téléchargés en arrière-plan.
    unawaited(ref.read(downloadProvider.notifier).run(onlySetId: result.setId));
    if (!mounted) return;
    showMessage(
      context,
      status == CopyStatus.souhaite
          ? '« ${hit.name} » ajouté à la liste d\'envies.'
          : '« ${hit.name} » ajouté à la collection.',
    );
    Navigator.of(context).pop(result.setId);
  }

  Future<void> _scan() async {
    final code = await Navigator.of(context)
        .push<String>(MaterialPageRoute(builder: (_) => const ScanScreen()));
    if (code == null || !mounted) return;
    final db = ref.read(databaseProvider);
    final catalog = ref.read(catalogDbProvider);

    // 1. Code déjà connu.
    final known = await db.lookupBarcode(code);
    if (known != null) {
      await _showNumber(known, catalog);
      return;
    }

    // 2. Recherche sur Brickset.
    final settings = ref.read(settingsProvider);
    if (settings.hasBricksetKey) {
      try {
        final found = await BricksetApi(
          client: ref.read(httpClientProvider),
          apiKey: settings.bricksetKey,
        ).findByBarcode(code);
        if (found != null) {
          await db.rememberBarcode(code, found.setNumber);
          if (!mounted) return;
          await _showNumber(found.setNumber, catalog);
          return;
        }
      } on ApiException catch (e) {
        if (mounted) showMessage(context, e.message, error: true);
      } on Exception {
        if (mounted) {
          showMessage(
            context,
            'Brickset injoignable (pas de connexion ?).',
            error: true,
          );
        }
      }
    }

    // 3. Code inconnu : l'utilisateur tape le numéro, qui sera retenu.
    if (!mounted) return;
    final number = await promptText(
      context,
      title: 'Code-barres inconnu',
      label: 'Numéro du set (imprimé sur la boîte)',
      keyboardType: TextInputType.number,
      confirmLabel: 'Chercher',
    );
    if (number == null || number.trim().isEmpty || !mounted) return;
    _pendingBarcode = code;
    _query.text = number.trim();
    await _search(number.trim());
    if (mounted) {
      showMessage(
        context,
        'Choisis le set : le code-barres sera associé à ce numéro pour les prochains scans.',
      );
    }
  }

  Future<void> _showNumber(String setNumber, CatalogDatabase catalog) async {
    _query.text = setNumber;
    await _search(setNumber);
    final hit = await catalog.byNumber(setNumber);
    if (hit != null && mounted) await _choose(hit);
  }

  @override
  Widget build(BuildContext context) {
    final info = ref.watch(catalogInfoProvider);
    final catalogEmpty = (info.value?.count ?? 0) == 0;
    final theme = Theme.of(context);
    final sets = ref.watch(setsProvider).value ?? const <SetEntry>[];
    final owned = <String, int>{};
    final copies = ref.watch(copiesProvider).value ?? const <CopyEntry>[];
    final setNumberById = {
      for (final s in sets) s.id: s.setNumber.toLowerCase(),
    };
    for (final c in copies) {
      final n = setNumberById[c.setId];
      if (n != null) owned[n] = (owned[n] ?? 0) + 1;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ajouter un set'),
        actions: [
          TextButton.icon(
            onPressed: _manual,
            icon: const Icon(Icons.edit_note),
            label: const Text('Saisie manuelle'),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _query,
                    autofocus: !Platform.isAndroid,
                    decoration: const InputDecoration(
                      labelText: 'Numéro ou nom du set',
                      hintText: 'ex. 75192 ou Faucon',
                      prefixIcon: Icon(Icons.search),
                    ),
                    onChanged: _onQuery,
                    onSubmitted: _search,
                  ),
                ),
                if (Platform.isAndroid) ...[
                  const SizedBox(width: 8),
                  IconButton.filled(
                    tooltip: 'Scanner le code-barres',
                    iconSize: 28,
                    icon: const Icon(Icons.qr_code_scanner),
                    onPressed: _scan,
                  ),
                ],
              ],
            ),
          ),
          if (_searching) const LinearProgressIndicator(minHeight: 2),
          if (catalogEmpty)
            Padding(
              padding: const EdgeInsets.all(16),
              child: Card(
                color: theme.colorScheme.secondaryContainer,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Le catalogue n'est pas encore téléchargé",
                        style: theme.textTheme.titleMedium,
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Il contient la liste de tous les sets Lego (Rebrickable) et '
                        'permet de retrouver un set par son numéro ou son nom, même '
                        'sans connexion. Le téléchargement pèse quelques mégaoctets.',
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          FilledButton.icon(
                            icon: const Icon(Icons.download),
                            label: const Text('Télécharger le catalogue'),
                            onPressed: () async {
                              final ok = await updateCatalog(context, ref);
                              if (ok && _query.text.isNotEmpty) {
                                _search(_query.text);
                              }
                            },
                          ),
                          OutlinedButton(
                            onPressed: _manual,
                            child: const Text('Saisie manuelle'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          Expanded(
            child: _query.text.trim().isEmpty
                ? (catalogEmpty
                      ? const SizedBox.shrink()
                      : EmptyState(
                          icon: Icons.search,
                          title: 'Tape un numéro ou un nom',
                          message: Platform.isAndroid
                              ? 'ou scanne le code-barres de la boîte.'
                              : 'Les variantes (75192-1, 75192-2) sont distinguées.',
                        ))
                : _hits.isEmpty && !_searching
                ? EmptyState(
                    icon: Icons.search_off,
                    title: 'Aucun set trouvé',
                    message: catalogEmpty
                        ? 'Télécharge le catalogue, ou saisis le set à la main.'
                        : 'Autre marque, set récent ou absent du catalogue : '
                              'saisis-le à la main.',
                    actions: [
                      FilledButton.tonal(
                        onPressed: _manual,
                        child: const Text('Saisie manuelle'),
                      ),
                    ],
                  )
                : ListView.builder(
                    padding: const EdgeInsets.only(bottom: 24),
                    itemCount: _hits.length,
                    itemBuilder: (context, i) {
                      final hit = _hits[i];
                      final count = owned[hit.setNum.toLowerCase()] ?? 0;
                      return ListTile(
                        onTap: () => _choose(hit),
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: PartImage(url: hit.imgUrl, size: 56),
                        ),
                        title: Text('${hit.setNum} · ${hit.name}'),
                        subtitle: Text(
                          [
                            ?hit.theme,
                            ?hit.subtheme,
                            if (hit.year != null) '${hit.year}',
                            if (hit.numParts != null)
                              plural(hit.numParts!, 'pièce'),
                          ].join(' · '),
                        ),
                        trailing: count > 0
                            ? Chip(
                                label: Text(
                                  count == 1 ? 'Déjà 1' : 'Déjà $count',
                                ),
                                visualDensity: VisualDensity.compact,
                              )
                            : const Icon(Icons.add_circle_outline),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _AddSheet extends StatelessWidget {
  const _AddSheet({required this.hit, required this.existingCopies});

  final CatalogHit hit;
  final int existingCopies;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: PartImage(url: hit.imgUrl, size: 72),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(hit.name, style: theme.textTheme.titleMedium),
                      Text(
                        [
                          hit.setNum,
                          ?hit.theme,
                          if (hit.year != null) '${hit.year}',
                        ].join(' · '),
                        style: theme.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (existingCopies > 0) ...[
              const SizedBox(height: 12),
              Text(
                'Ce set est déjà dans ta collection '
                '(${plural(existingCopies, 'exemplaire')}). Un nouvel exemplaire '
                'sera ajouté à la même fiche.',
              ),
            ],
            const SizedBox(height: 16),
            FilledButton.icon(
              icon: const Icon(Icons.check),
              label: const Text('Je le possède'),
              onPressed: () => Navigator.pop(context, CopyStatus.possede),
            ),
            const SizedBox(height: 8),
            FilledButton.tonalIcon(
              icon: const Icon(Icons.favorite_border),
              label: const Text("Je le souhaite (liste d'envies)"),
              onPressed: () => Navigator.pop(context, CopyStatus.souhaite),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Annuler'),
            ),
          ],
        ),
      ),
    );
  }
}
