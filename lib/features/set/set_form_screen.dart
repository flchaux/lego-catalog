import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../data/database.dart';
import '../../data/enums.dart';
import '../../data/queries.dart';
import '../../widgets/common.dart';
import '../../widgets/images.dart';

/// Création d'un set saisi à la main, ou modification d'une fiche.
class SetFormScreen extends ConsumerStatefulWidget {
  const SetFormScreen({super.key, this.existing, this.initialNumber});

  /// Fiche à modifier (null : nouvelle fiche saisie à la main).
  final SetEntry? existing;

  /// Numéro pré-rempli (set absent du catalogue).
  final String? initialNumber;

  @override
  ConsumerState<SetFormScreen> createState() => _SetFormScreenState();
}

class _SetFormScreenState extends ConsumerState<SetFormScreen> {
  final _form = GlobalKey<FormState>();
  late final TextEditingController _number;
  late final TextEditingController _name;
  late final TextEditingController _theme;
  late final TextEditingController _subtheme;
  late final TextEditingController _year;
  late final TextEditingController _pieces;
  late final TextEditingController _minifigs;
  late final TextEditingController _description;
  late String _brand;
  String? _imagePath;
  CopyStatus _status = CopyStatus.possede;
  bool _saving = false;
  bool _busyImage = false;

  bool get _isNew => widget.existing == null;

  @override
  void initState() {
    super.initState();
    final s = widget.existing;
    _number = TextEditingController(
      text: s?.setNumber ?? widget.initialNumber ?? '',
    );
    _name = TextEditingController(text: s?.name ?? '');
    _theme = TextEditingController(text: s?.theme ?? '');
    _subtheme = TextEditingController(text: s?.subtheme ?? '');
    _year = TextEditingController(text: s?.year?.toString() ?? '');
    _pieces = TextEditingController(text: s?.pieceCount?.toString() ?? '');
    _minifigs = TextEditingController(text: s?.minifigCount?.toString() ?? '');
    _description = TextEditingController(text: s?.description ?? '');
    _brand = s?.brand ?? 'Lego';
    _imagePath = s?.imagePath;
  }

  @override
  void dispose() {
    for (final c in [
      _number,
      _name,
      _theme,
      _subtheme,
      _year,
      _pieces,
      _minifigs,
      _description,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  String? _text(TextEditingController c) {
    final t = c.text.trim();
    return t.isEmpty ? null : t;
  }

  int? _int(TextEditingController c) => int.tryParse(c.text.trim());

  String? _validateInt(String? v) {
    if (v == null || v.trim().isEmpty) return null;
    return int.tryParse(v.trim()) == null ? 'Nombre entier attendu' : null;
  }

  Future<void> _pickImage({bool camera = false}) async {
    setState(() => _busyImage = true);
    try {
      String? source;
      if (Platform.isAndroid) {
        final picked = await ImagePicker().pickImage(
          source: camera ? ImageSource.camera : ImageSource.gallery,
        );
        source = picked?.path;
      } else {
        final files = await FilePicker.pickFiles(
          type: FileType.image,
          dialogTitle: "Choisir l'image du set",
        );
        if (files.isNotEmpty) source = files.first.path;
      }
      if (source == null) return;
      final relative = await ref
          .read(filesServiceProvider)
          .importSetImage(source);
      if (mounted) setState(() => _imagePath = relative);
    } catch (e) {
      if (mounted) showMessage(context, "Image non ajoutée : $e", error: true);
    } finally {
      if (mounted) setState(() => _busyImage = false);
    }
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    setState(() => _saving = true);
    final db = ref.read(databaseProvider);
    final data = SetsCompanion(
      brand: Value(_brand),
      setNumber: Value(_number.text.trim()),
      name: Value(_name.text.trim()),
      theme: Value(_text(_theme)),
      subtheme: Value(_text(_subtheme)),
      year: Value(_int(_year)),
      pieceCount: Value(_int(_pieces)),
      minifigCount: Value(_int(_minifigs)),
      description: Value(_text(_description)),
      imagePath: Value(_imagePath),
    );
    try {
      if (_isNew) {
        final setId = await db.createSet(
          data.copyWith(source: Value(SetSource.manuel.code)),
        );
        await db.createCopy(
          setId,
          CopiesCompanion(status: Value(_status.code)),
        );
        if (mounted) Navigator.of(context).pop(setId);
      } else {
        await db.updateSet(widget.existing!.id, data);
        if (mounted) Navigator.of(context).pop(widget.existing!.id);
      }
    } catch (e) {
      if (mounted) {
        setState(() => _saving = false);
        showMessage(context, 'Enregistrement impossible : $e', error: true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final brands = ref.watch(brandsProvider).value ?? const <BrandEntry>[];
    final brandNames = [
      for (final b in brands) b.name,
      if (!brands.any((b) => b.name == _brand)) _brand,
    ];
    final themes = {
      for (final s in ref.watch(setsProvider).value ?? const <SetEntry>[])
        if (s.theme != null && s.theme!.isNotEmpty) s.theme!,
    }.toList()..sort();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _isNew ? 'Nouveau set (saisie manuelle)' : 'Modifier la fiche',
        ),
        actions: [
          TextButton(
            onPressed: _saving ? null : _save,
            child: const Text('Enregistrer'),
          ),
        ],
      ),
      body: Form(
        key: _form,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            DropdownButtonFormField<String>(
              initialValue: _brand,
              decoration: const InputDecoration(labelText: 'Marque'),
              items: [
                for (final b in brandNames)
                  DropdownMenuItem(value: b, child: Text(b)),
              ],
              onChanged: (v) => setState(() => _brand = v ?? _brand),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _number,
              decoration: const InputDecoration(
                labelText: 'Numéro',
                hintText: 'ex. 75192-1',
              ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _name,
              decoration: const InputDecoration(labelText: 'Nom *'),
              validator: (v) => (v == null || v.trim().isEmpty)
                  ? 'Le nom est obligatoire'
                  : null,
            ),
            const SizedBox(height: 12),
            Autocomplete<String>(
              initialValue: TextEditingValue(text: _theme.text),
              optionsBuilder: (value) {
                final q = value.text.toLowerCase();
                if (q.isEmpty) return const Iterable<String>.empty();
                return themes.where((t) => t.toLowerCase().contains(q));
              },
              onSelected: (v) => _theme.text = v,
              fieldViewBuilder: (context, controller, focus, onSubmit) =>
                  TextFormField(
                    controller: controller,
                    focusNode: focus,
                    decoration: const InputDecoration(labelText: 'Thème'),
                    onChanged: (v) => _theme.text = v,
                  ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _subtheme,
              decoration: const InputDecoration(labelText: 'Sous-thème'),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _year,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Année'),
                    validator: _validateInt,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    controller: _pieces,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Pièces'),
                    validator: _validateInt,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    controller: _minifigs,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Minifigs'),
                    validator: _validateInt,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _description,
              minLines: 3,
              maxLines: 10,
              decoration: const InputDecoration(labelText: 'Description'),
            ),
            const SizedBox(height: 16),
            Text('Image du set', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    width: 120,
                    height: 120,
                    color: Colors.white,
                    child: _busyImage
                        ? const Center(child: CircularProgressIndicator())
                        : LocalImage(_imagePath, width: 120, height: 120),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      if (Platform.isAndroid)
                        OutlinedButton.icon(
                          onPressed: _busyImage
                              ? null
                              : () => _pickImage(camera: true),
                          icon: const Icon(Icons.photo_camera_outlined),
                          label: const Text('Prendre une photo'),
                        ),
                      OutlinedButton.icon(
                        onPressed: _busyImage ? null : _pickImage,
                        icon: const Icon(Icons.image_outlined),
                        label: const Text('Choisir une image'),
                      ),
                      if (_imagePath != null)
                        TextButton(
                          onPressed: () => setState(() => _imagePath = null),
                          child: const Text("Retirer l'image"),
                        ),
                    ],
                  ),
                ),
              ],
            ),
            if (_isNew) ...[
              const SizedBox(height: 20),
              Text(
                'Premier exemplaire',
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const SizedBox(height: 8),
              SegmentedButton<CopyStatus>(
                segments: [
                  for (final s in CopyStatus.values)
                    ButtonSegment(value: s, label: Text(s.label)),
                ],
                selected: {_status},
                onSelectionChanged: (v) => setState(() => _status = v.first),
              ),
            ],
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _saving ? null : _save,
              icon: const Icon(Icons.check),
              label: Text(_isNew ? 'Créer le set' : 'Enregistrer'),
            ),
          ],
        ),
      ),
    );
  }
}
