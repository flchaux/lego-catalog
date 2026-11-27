import 'dart:async';
import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/format.dart';
import '../../app/providers.dart';
import '../../data/database.dart';
import '../../data/enums.dart';
import '../../data/queries.dart';
import '../../services/bricklink.dart';
import '../../services/files_service.dart';
import '../../widgets/attachments_section.dart';
import '../../widgets/common.dart';
import '../inventaire/inventory_screen.dart';
import 'photos_section.dart';

/// Fiche d'un exemplaire. Chaque modification est enregistrée aussitôt.
class CopyScreen extends ConsumerWidget {
  const CopyScreen({super.key, required this.copyId});

  final String copyId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final copy = ref.watch(copyProvider(copyId));
    return copy.when(
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, _) => Scaffold(body: Center(child: Text('Erreur : $e'))),
      data: (c) {
        if (c == null) {
          return Scaffold(
            appBar: AppBar(),
            body: const EmptyState(
              icon: Icons.delete_outline,
              title: "Cet exemplaire n'existe plus.",
            ),
          );
        }
        final set = ref.watch(setProvider(c.setId)).value;
        return _CopyForm(key: ValueKey(c.id), initial: c, set: set);
      },
    );
  }
}

class _CopyForm extends ConsumerStatefulWidget {
  const _CopyForm({super.key, required this.initial, required this.set});

  final CopyEntry initial;
  final SetEntry? set;

  @override
  ConsumerState<_CopyForm> createState() => _CopyFormState();
}

class _CopyFormState extends ConsumerState<_CopyForm> {
  late final TextEditingController _place;
  late final TextEditingController _price;
  late final TextEditingController _value;
  late final TextEditingController _extras;
  late final TextEditingController _storage;
  late final TextEditingController _folder;
  late final TextEditingController _notes;
  late CopyStatus _status;
  String? _origin;
  String? _date;
  String? _condition;
  String? _box;
  String? _instructions;
  bool? _stickers;
  String? _priceError;
  String? _valueError;
  Timer? _debounce;
  CopiesCompanion _pending = const CopiesCompanion();
  bool _saved = true;
  late final AppDatabase _db;

  String get _copyId => widget.initial.id;

  @override
  void initState() {
    super.initState();
    _db = ref.read(databaseProvider);
    final c = widget.initial;
    _place = TextEditingController(text: c.purchasePlace ?? '');
    _price = TextEditingController(text: _centsText(c.purchasePriceCents));
    _value = TextEditingController(text: _centsText(c.estimatedValueCents));
    _extras = TextEditingController(text: c.extras ?? '');
    _storage = TextEditingController(text: c.storageLocation ?? '');
    _folder = TextEditingController(text: c.pcFolderPath ?? '');
    _notes = TextEditingController(text: c.notes ?? '');
    _status = CopyStatus.of(c.status);
    _origin = c.origin;
    _date = c.purchaseDate;
    _condition = c.condition;
    _box = c.boxState;
    _instructions = c.instructionsState;
    _stickers = c.stickersApplied;
  }

  static String _centsText(int? cents) => cents == null
      ? ''
      : formatEuros(cents, withSymbol: false).replaceAll(' ', ' ');

  @override
  void dispose() {
    _flush();
    for (final c in [
      _place,
      _price,
      _value,
      _extras,
      _storage,
      _folder,
      _notes,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  /// Regroupe les modifications et les enregistre après une courte pause.
  void _queue(CopiesCompanion change, {bool immediate = false}) {
    _pending = _merge(_pending, change);
    if (_saved) setState(() => _saved = false);
    _debounce?.cancel();
    if (immediate) {
      _flush();
    } else {
      _debounce = Timer(const Duration(milliseconds: 600), _flush);
    }
  }

  void _flush() {
    _debounce?.cancel();
    final changes = _pending;
    _pending = const CopiesCompanion();
    if (_isEmpty(changes)) return;
    _db.updateCopy(_copyId, changes).then((_) {
      if (mounted) setState(() => _saved = true);
    });
  }

  static bool _isEmpty(CopiesCompanion c) => c.toColumns(false).isEmpty;

  static CopiesCompanion _merge(CopiesCompanion a, CopiesCompanion b) {
    Value<T> pick<T>(Value<T> x, Value<T> y) => y.present ? y : x;
    return CopiesCompanion(
      status: pick(a.status, b.status),
      origin: pick(a.origin, b.origin),
      purchasePlace: pick(a.purchasePlace, b.purchasePlace),
      purchaseDate: pick(a.purchaseDate, b.purchaseDate),
      purchasePriceCents: pick(a.purchasePriceCents, b.purchasePriceCents),
      estimatedValueCents: pick(a.estimatedValueCents, b.estimatedValueCents),
      condition: pick(a.condition, b.condition),
      boxState: pick(a.boxState, b.boxState),
      instructionsState: pick(a.instructionsState, b.instructionsState),
      stickersApplied: pick(a.stickersApplied, b.stickersApplied),
      extras: pick(a.extras, b.extras),
      storageLocation: pick(a.storageLocation, b.storageLocation),
      pcFolderPath: pick(a.pcFolderPath, b.pcFolderPath),
      notes: pick(a.notes, b.notes),
    );
  }

  String? _clean(String v) => v.trim().isEmpty ? null : v.trim();

  void _onAmount(String text, {required bool purchase}) {
    try {
      final cents = parseEuros(text);
      setState(() => purchase ? _priceError = null : _valueError = null);
      _queue(
        purchase
            ? CopiesCompanion(purchasePriceCents: Value(cents))
            : CopiesCompanion(estimatedValueCents: Value(cents)),
      );
    } on FormatException {
      setState(() {
        if (purchase) {
          _priceError = 'Montant illisible (ex. 49,99)';
        } else {
          _valueError = 'Montant illisible (ex. 49,99)';
        }
      });
    }
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: parseIsoDate(_date) ?? now,
      firstDate: DateTime(1949),
      lastDate: DateTime(now.year + 1, 12, 31),
      helpText: "Date d'achat",
    );
    if (picked == null) return;
    setState(() => _date = toIsoDate(picked));
    _queue(CopiesCompanion(purchaseDate: Value(_date)), immediate: true);
  }

  Future<void> _pickFolder() async {
    final folder = await pickFolderPath(
      dialogTitle: 'Dossier de cet exemplaire sur le PC',
    );
    if (folder == null) return;
    _folder.text = folder;
    _queue(CopiesCompanion(pcFolderPath: Value(folder)), immediate: true);
  }

  Future<void> _delete() async {
    final ok = await confirm(
      context,
      title: 'Supprimer cet exemplaire ?',
      message: 'Ses photos, pièces jointes et pièces manquantes seront aussi supprimées.',
      confirmLabel: 'Supprimer',
      destructive: true,
    );
    if (!ok) return;
    _pending = const CopiesCompanion();
    _debounce?.cancel();
    await _db.deleteCopy(_copyId);
    if (mounted) {
      Navigator.of(context).pop();
      showMessage(context, 'Exemplaire supprimé.');
    }
  }

  Widget _dropdown<T extends Coded>({
    required String label,
    required List<T> values,
    required String? current,
    required void Function(String? code) onChanged,
  }) {
    return DropdownButtonFormField<String?>(
      initialValue: values.any((v) => v.code == current) ? current : null,
      decoration: InputDecoration(labelText: label),
      items: [
        const DropdownMenuItem(value: null, child: Text('Non renseigné')),
        for (final v in values)
          DropdownMenuItem(value: v.code, child: Text(v.label)),
      ],
      onChanged: onChanged,
    );
  }

  @override
  Widget build(BuildContext context) {
    final set = widget.set;
    final theme = Theme.of(context);
    final isLego = set != null && set.brand.toLowerCase() == 'lego';
    final title = set == null
        ? 'Exemplaire'
        : 'Exemplaire · ${set.setNumber.isEmpty ? set.name : set.setNumber}';

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 4),
            child: Center(
              child: Text(
                _saved ? 'Enregistré' : 'Enregistrement…',
                style: theme.textTheme.bodySmall,
              ),
            ),
          ),
          PopupMenuButton<String>(
            onSelected: (v) {
              if (v == 'delete') _delete();
            },
            itemBuilder: (_) => const [
              PopupMenuItem(
                value: 'delete',
                child: Text('Supprimer cet exemplaire'),
              ),
            ],
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 48),
        children: [
          if (set != null)
            ListTile(
              title: Text(set.name, style: theme.textTheme.titleMedium),
              subtitle: Text(
                [
                  set.brand,
                  set.setNumber,
                  set.theme ?? '',
                ].where((t) => t.isNotEmpty).join(' · '),
              ),
            ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: SegmentedButton<CopyStatus>(
              segments: [
                for (final s in CopyStatus.values)
                  ButtonSegment(value: s, label: Text(s.label)),
              ],
              selected: {_status},
              onSelectionChanged: (v) {
                setState(() => _status = v.first);
                _queue(
                  CopiesCompanion(status: Value(v.first.code)),
                  immediate: true,
                );
              },
            ),
          ),
          const SectionTitle('Achat'),
          _padded(
            _dropdown(
              label: 'Origine',
              values: CopyOrigin.values,
              current: _origin,
              onChanged: (v) {
                setState(() => _origin = v);
                _queue(CopiesCompanion(origin: Value(v)), immediate: true);
              },
            ),
          ),
          _padded(
            TextField(
              controller: _place,
              decoration: const InputDecoration(
                labelText: "Lieu d'achat (magasin, site)",
              ),
              onChanged: (v) =>
                  _queue(CopiesCompanion(purchasePlace: Value(_clean(v)))),
            ),
          ),
          _padded(
            Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: _pickDate,
                    child: InputDecorator(
                      decoration: const InputDecoration(
                        labelText: "Date d'achat",
                        suffixIcon: Icon(Icons.calendar_today_outlined),
                      ),
                      child: Text(_date == null ? '' : formatIsoDate(_date)),
                    ),
                  ),
                ),
                if (_date != null)
                  IconButton(
                    tooltip: 'Effacer la date',
                    icon: const Icon(Icons.close),
                    onPressed: () {
                      setState(() => _date = null);
                      _queue(
                        const CopiesCompanion(purchaseDate: Value(null)),
                        immediate: true,
                      );
                    },
                  ),
              ],
            ),
          ),
          _padded(
            TextField(
              controller: _price,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: InputDecoration(
                labelText: "Prix d'achat",
                suffixText: '€',
                errorText: _priceError,
              ),
              onChanged: (v) => _onAmount(v, purchase: true),
            ),
          ),
          const SectionTitle('Valeur'),
          _padded(
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: TextField(
                    controller: _value,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: InputDecoration(
                      labelText: 'Valeur estimée',
                      suffixText: '€',
                      helperText: "D'après le guide des prix BrickLink",
                      errorText: _valueError,
                    ),
                    onChanged: (v) => _onAmount(v, purchase: false),
                  ),
                ),
                if (isLego && set.setNumber.isNotEmpty) ...[
                  const SizedBox(width: 8),
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: OutlinedButton(
                      onPressed: () => FilesService.openUrl(
                        bricklinkSetUrl(set.setNumber).toString(),
                      ),
                      child: const Text('BrickLink'),
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SectionTitle('État'),
          _padded(
            _dropdown(
              label: 'État du set',
              values: SetCondition.values,
              current: _condition,
              onChanged: (v) {
                setState(() => _condition = v);
                _queue(CopiesCompanion(condition: Value(v)), immediate: true);
              },
            ),
          ),
          _padded(
            _dropdown(
              label: 'Boîte',
              values: BoxState.values,
              current: _box,
              onChanged: (v) {
                setState(() => _box = v);
                _queue(CopiesCompanion(boxState: Value(v)), immediate: true);
              },
            ),
          ),
          _padded(
            _dropdown(
              label: 'Notice papier',
              values: InstructionsState.values,
              current: _instructions,
              onChanged: (v) {
                setState(() => _instructions = v);
                _queue(
                  CopiesCompanion(instructionsState: Value(v)),
                  immediate: true,
                );
              },
            ),
          ),
          _padded(
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Autocollants', style: theme.textTheme.bodySmall),
                const SizedBox(height: 6),
                SegmentedButton<int>(
                  showSelectedIcon: false,
                  segments: const [
                    ButtonSegment(value: 0, label: Text('Non renseigné')),
                    ButtonSegment(value: 1, label: Text('Posés')),
                    ButtonSegment(value: 2, label: Text('Non posés')),
                  ],
                  selected: {
                    switch (_stickers) {
                      null => 0,
                      true => 1,
                      false => 2,
                    },
                  },
                  onSelectionChanged: (v) {
                    final value = switch (v.first) {
                      1 => true,
                      2 => false,
                      _ => null,
                    };
                    setState(() => _stickers = value);
                    _queue(
                      CopiesCompanion(stickersApplied: Value(value)),
                      immediate: true,
                    );
                  },
                ),
              ],
            ),
          ),
          _padded(
            TextField(
              controller: _extras,
              minLines: 1,
              maxLines: 5,
              decoration: const InputDecoration(
                labelText: 'Éléments supplémentaires',
                hintText: 'ex. kit LED, présentoir, minifig en plus',
              ),
              onChanged: (v) =>
                  _queue(CopiesCompanion(extras: Value(_clean(v)))),
            ),
          ),
          _padded(
            TextField(
              controller: _storage,
              decoration: const InputDecoration(
                labelText: 'Rangement (lieu où se trouve le set)',
              ),
              onChanged: (v) =>
                  _queue(CopiesCompanion(storageLocation: Value(_clean(v)))),
            ),
          ),
          if (!Platform.isAndroid)
            _padded(
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _folder,
                      decoration: const InputDecoration(
                        labelText: 'Dossier sur le PC',
                      ),
                      onChanged: (v) => _queue(
                        CopiesCompanion(pcFolderPath: Value(_clean(v))),
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Choisir le dossier',
                    icon: const Icon(Icons.folder_open_outlined),
                    onPressed: _pickFolder,
                  ),
                  IconButton(
                    tooltip: 'Ouvrir le dossier',
                    icon: const Icon(Icons.launch),
                    onPressed: _folder.text.trim().isEmpty
                        ? null
                        : () async {
                            final error = await ref
                                .read(filesServiceProvider)
                                .openFolder(_folder.text.trim());
                            if (error != null && context.mounted) {
                              showMessage(context, error, error: true);
                            }
                          },
                  ),
                ],
              ),
            ),
          _padded(
            TextField(
              controller: _notes,
              minLines: 2,
              maxLines: 10,
              decoration: const InputDecoration(labelText: 'Notes'),
              onChanged: (v) =>
                  _queue(CopiesCompanion(notes: Value(_clean(v)))),
            ),
          ),
          const SectionTitle('Photos'),
          PhotosSection(copyId: _copyId),
          const SectionTitle('Notices, documents et liens'),
          AttachmentsSection(copyId: _copyId),
          const SectionTitle('Inventaire'),
          if (set != null) _InventorySummary(set: set, copyId: _copyId),
        ],
      ),
    );
  }

  Widget _padded(Widget child) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
    child: child,
  );
}

class _InventorySummary extends ConsumerWidget {
  const _InventorySummary({required this.set, required this.copyId});

  final SetEntry set;
  final String copyId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    if (set.source != SetSource.rebrickable.code) {
      return const Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Text("Pas d'inventaire pour un set saisi à la main."),
      );
    }
    final parts =
        ref.watch(setPartsProvider(set.id)).value ?? const <SetPartEntry>[];
    final missing =
        ref.watch(missingPartsProvider(copyId)).value ??
        const <MissingPartEntry>[];
    final total = parts
        .where((p) => !p.isSpare)
        .fold<int>(0, (s, p) => s + p.quantity);
    final missingCount = missing.fold<int>(0, (s, m) => s + m.quantity);
    final text = !set.inventoryLoaded
        ? "L'inventaire n'est pas encore téléchargé."
        : parts.isEmpty
        ? 'Inventaire vide.'
        : '${plural(total, 'pièce')} au total, '
              '${missingCount == 0 ? 'aucune manquante' : plural(missingCount, 'manquante')}.';
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            text,
            style: missingCount > 0
                ? theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.error,
                  )
                : null,
          ),
          const SizedBox(height: 8),
          FilledButton.tonalIcon(
            icon: const Icon(Icons.checklist),
            label: const Text("Ouvrir l'inventaire"),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => InventoryScreen(setId: set.id, copyId: copyId),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
