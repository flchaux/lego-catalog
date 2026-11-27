import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/format.dart';
import '../../app/providers.dart';
import '../../app/version.dart';
import '../../data/database.dart';
import '../../data/ids.dart';
import '../../data/queries.dart';
import '../../services/app_paths.dart';
import '../../services/brickset_api.dart';
import '../../services/csv_export.dart';
import '../../services/exchange_service.dart';
import '../../services/files_service.dart';
import '../../services/rebrickable/rebrickable_api.dart';
import '../../widgets/common.dart';
import '../../widgets/deliver_file.dart';
import '../../widgets/progress_dialog.dart';
import 'catalog_update.dart';

/// Réglages : catalogue, clés API, échange entre appareils, sauvegardes,
/// marques.
class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  late final TextEditingController _rebrickable;
  late final TextEditingController _brickset;
  bool _showKeys = false;
  bool _includePdf = false;
  List<BackupInfo> _backups = const [];

  @override
  void initState() {
    super.initState();
    final s = ref.read(settingsProvider);
    _rebrickable = TextEditingController(text: s.rebrickableKey);
    _brickset = TextEditingController(text: s.bricksetKey);
    _loadBackups();
    ref.read(downloadProvider.notifier).refreshPending();
  }

  @override
  void dispose() {
    _rebrickable.dispose();
    _brickset.dispose();
    super.dispose();
  }

  Future<void> _loadBackups() async {
    final list = await ref.read(exchangeServiceProvider).listBackups();
    if (mounted) setState(() => _backups = list);
  }

  Future<void> _saveKeys() async {
    await ref
        .read(settingsProvider.notifier)
        .change(
          (s) => s.copyWith(
            rebrickableKey: _rebrickable.text.trim(),
            bricksetKey: _brickset.text.trim(),
          ),
        );
    await ref.read(downloadProvider.notifier).refreshPending();
  }

  Future<void> _testRebrickable() async {
    await _saveKeys();
    final key = _rebrickable.text.trim();
    if (key.isEmpty) {
      if (mounted) showMessage(context, 'Saisis d\'abord la clé.', error: true);
      return;
    }
    try {
      await RebrickableApi(
        client: ref.read(httpClientProvider),
        apiKey: key,
        minInterval: Duration.zero,
      ).checkKey();
      if (mounted) showMessage(context, 'Clé Rebrickable valide.');
      ref.read(downloadProvider.notifier).run();
    } on ApiException catch (e) {
      if (mounted) showMessage(context, e.message, error: true);
    } catch (_) {
      if (mounted) {
        showMessage(
          context,
          'Rebrickable injoignable (pas de connexion ?).',
          error: true,
        );
      }
    }
  }

  Future<void> _testBrickset() async {
    await _saveKeys();
    final key = _brickset.text.trim();
    if (key.isEmpty) {
      if (mounted) showMessage(context, 'Saisis d\'abord la clé.', error: true);
      return;
    }
    try {
      await BricksetApi(
        client: ref.read(httpClientProvider),
        apiKey: key,
      ).checkKey();
      if (mounted) showMessage(context, 'Clé Brickset valide.');
      ref.read(downloadProvider.notifier).run();
    } on ApiException catch (e) {
      if (mounted) showMessage(context, e.message, error: true);
    } catch (_) {
      if (mounted) {
        showMessage(
          context,
          'Brickset injoignable (pas de connexion ?).',
          error: true,
        );
      }
    }
  }

  // ============================================================== export

  Future<void> _export() async {
    final exchange = ref.read(exchangeServiceProvider);
    try {
      final result = await runWithProgress<ExportResult>(
        context,
        title: 'Export de la collection',
        task: (_) => exchange.export(includePdf: _includePdf),
      );
      if (!mounted) return;
      final size = await result.file.length();
      final summary =
          '${plural(result.setCount, 'set')}, ${plural(result.copyCount, 'exemplaire')}, '
          '${plural(result.fileCount, 'fichier')} (${formatBytes(size)}).';
      if (Platform.isAndroid) {
        if (!mounted) return;
        final choice = await showModalBottomSheet<String>(
          context: context,
          showDragHandle: true,
          builder: (context) => SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text('Archive prête : $summary'),
                ),
                ListTile(
                  leading: const Icon(Icons.share_outlined),
                  title: const Text('Partager…'),
                  subtitle: const Text(
                    'Google Drive, e-mail, Quick Share, autre appareil',
                  ),
                  onTap: () => Navigator.pop(context, 'share'),
                ),
                ListTile(
                  leading: const Icon(Icons.save_alt_outlined),
                  title: const Text('Enregistrer sur le téléphone…'),
                  enabled: size < 300 * 1024 * 1024,
                  onTap: () => Navigator.pop(context, 'save'),
                ),
              ],
            ),
          ),
        );
        if (choice == 'share') {
          await FilesService.share(
            result.file,
            mimeType: 'application/zip',
            title: result.fileName,
          );
        } else if (choice == 'save') {
          final saved = await FilesService.saveSmallFile(
            fileName: result.fileName,
            bytes: await result.file.readAsBytes(),
            mimeType: 'application/zip',
          );
          if (saved && mounted) showMessage(context, 'Archive enregistrée.');
        }
      } else {
        final target = await FilesService.saveToChosenFolder(
          result.file,
          result.fileName,
          dialogTitle: "Dossier où enregistrer l'archive",
        );
        if (target != null && mounted) {
          showMessage(context, 'Archive enregistrée : $target\n$summary');
        }
      }
    } catch (e) {
      if (mounted) showMessage(context, 'Export impossible : $e', error: true);
    }
  }

  // ============================================================== import

  Future<void> _import({required bool replace}) async {
    final exchange = ref.read(exchangeServiceProvider);
    final paths = ref.read(appPathsProvider);
    try {
      final picked = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: const ['zip'],
        dialogTitle: "Choisir l'archive à importer",
      );
      if (picked.isEmpty || !mounted) return;
      final local = File(join(paths.temp.path, 'import-${Ids.random()}.zip'));
      await FilesService.copyPicked(picked.first, local);
      final manifest = await exchange.readManifest(local);
      if (!mounted) return;
      final when = DateTime.tryParse(manifest.exportedAt)?.toLocal();
      final description =
          'Archive exportée ${when == null ? '' : 'le ${formatTimestamp(when.millisecondsSinceEpoch)} '}'
          'depuis ${manifest.deviceName.isEmpty ? 'un autre appareil' : manifest.deviceName} : '
          '${plural(manifest.setCount, 'set')}, ${plural(manifest.copyCount, 'exemplaire')}'
          '${manifest.pdfIncluded ? ', PDF inclus' : ', sans les PDF'}.';
      final ok = await confirm(
        context,
        title: replace
            ? 'Remplacer toute la collection ?'
            : 'Importer et fusionner ?',
        message: replace
            ? '$description\n\nLa collection de cet appareil sera entièrement '
                  'remplacée par celle de l\'archive. Une sauvegarde est faite avant.'
            : '$description\n\nLes nouveautés seront ajoutées ; quand une fiche a été '
                  'modifiée des deux côtés, la modification la plus récente est gardée. '
                  'Une sauvegarde est faite avant.',
        confirmLabel: replace ? 'Remplacer' : 'Importer',
        destructive: replace,
      );
      if (!ok || !mounted) {
        await local.delete();
        return;
      }
      final summary = await runWithProgress<ImportSummary>(
        context,
        title: replace ? 'Remplacement de la collection' : 'Import et fusion',
        task: (_) => exchange.importArchive(local, replace: replace),
      );
      await local.delete();
      await _loadBackups();
      await ref.read(downloadProvider.notifier).refreshPending();
      if (mounted) await _showSummary(summary);
    } on ImportException catch (e) {
      if (mounted) showMessage(context, e.message, error: true);
    } catch (e) {
      if (mounted) showMessage(context, 'Import impossible : $e', error: true);
    }
  }

  Future<void> _showSummary(ImportSummary s) {
    String line(String label, MergeCounts c) =>
        '$label : ${c.added} ajouté(s), ${c.modified} modifié(s), ${c.deleted} supprimé(s)';
    final lines = s.replaced
        ? [
            'Sets : ${s.sets.added}',
            'Exemplaires : ${s.copies.added}',
            if (s.filesCopied > 0) 'Fichiers copiés : ${s.filesCopied}',
          ]
        : [
            line('Sets', s.sets),
            line('Exemplaires', s.copies),
            'Photos, documents, inventaires et marques : ${s.others.total} changement(s)',
            'Fichiers copiés : ${s.filesCopied}',
          ];
    return showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(s.replaced ? 'Collection remplacée' : 'Import terminé'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final l in lines)
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text(l),
              ),
            const SizedBox(height: 8),
            const Text(
              'La collection d\'avant a été sauvegardée : elle peut être restaurée '
              'depuis les Réglages.',
              style: TextStyle(fontStyle: FontStyle.italic),
            ),
          ],
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  Future<void> _restore(BackupInfo backup) async {
    final ok = await confirm(
      context,
      title: 'Revenir à cette sauvegarde ?',
      message:
          'La collection reviendra à son état du ${formatTimestamp(backup.date.millisecondsSinceEpoch)}. '
          "L'état actuel est d'abord sauvegardé.",
      confirmLabel: 'Restaurer',
      destructive: true,
    );
    if (!ok || !mounted) return;
    try {
      await runWithProgress<ImportSummary>(
        context,
        title: 'Restauration',
        task: (_) => ref.read(exchangeServiceProvider).restoreBackup(backup),
      );
      await _loadBackups();
      if (mounted) showMessage(context, 'Collection restaurée.');
    } on ImportException catch (e) {
      if (mounted) showMessage(context, e.message, error: true);
    } catch (e) {
      if (mounted) {
        showMessage(context, 'Restauration impossible : $e', error: true);
      }
    }
  }

  Future<void> _exportCsv() async {
    final db = ref.read(databaseProvider);
    final sets = await db.allSets();
    final copies = await db.allCopies();
    final bySet = <String, List<CopyEntry>>{};
    for (final c in copies) {
      bySet.putIfAbsent(c.setId, () => []).add(c);
    }
    sets.sort((a, b) => a.setNumber.compareTo(b.setNumber));
    final missing = ref.read(missingTotalsProvider).value ?? const {};
    final bytes = buildCollectionCsv(
      sets,
      bySet,
      missingByCopy: missing,
      includePcFolder: !Platform.isAndroid,
    );
    if (!mounted) return;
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
    final theme = Theme.of(context);
    final catalog = ref.watch(catalogInfoProvider);
    final downloads = ref.watch(downloadProvider);
    final brands = ref.watch(brandsProvider).value ?? const <BrandEntry>[];
    final paths = ref.watch(appPathsProvider);
    final pending = downloads.pending;

    return Scaffold(
      appBar: AppBar(title: const Text('Réglages')),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 48),
        children: [
          // ------------------------------------------------------ catalogue
          const SectionTitle('Catalogue Rebrickable'),
          ListTile(
            leading: const Icon(Icons.menu_book_outlined),
            title: Text(
              catalog.when(
                data: (c) => c.count == 0
                    ? 'Pas encore téléchargé'
                    : '${formatInt(c.count)} sets',
                loading: () => '…',
                error: (_, _) => 'Inconnu',
              ),
            ),
            subtitle: Text(
              catalog.value?.updatedAt == null
                  ? 'Liste de tous les sets, pour la recherche sans connexion.'
                  : 'Mis à jour le ${formatTimestamp(catalog.value!.updatedAt!)}',
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Align(
              alignment: Alignment.centerLeft,
              child: FilledButton.tonalIcon(
                icon: const Icon(Icons.sync),
                label: const Text('Mettre à jour le catalogue'),
                onPressed: () => updateCatalog(context, ref),
              ),
            ),
          ),

          // ------------------------------------------------------ clés API
          const SectionTitle('Clés API'),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'Les clés restent sur cet appareil : elles ne sont pas exportées.',
              style: theme.textTheme.bodySmall,
            ),
          ),
          _KeyField(
            controller: _rebrickable,
            label: 'Clé API Rebrickable',
            help:
                'Inventaires des pièces et nombre de minifigs. Clé gratuite : '
                'créer un compte sur rebrickable.com, puis Profil > Paramètres > API.',
            link: 'https://rebrickable.com/api/',
            obscure: !_showKeys,
            onSave: _saveKeys,
            onTest: _testRebrickable,
          ),
          _KeyField(
            controller: _brickset,
            label: 'Clé API Brickset',
            help:
                'Recherche par code-barres et description officielle des sets. '
                'Clé gratuite à demander sur brickset.com.',
            link: 'https://brickset.com/tools/webservices/requestkey',
            obscure: !_showKeys,
            onSave: _saveKeys,
            onTest: _testBrickset,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                icon: Icon(_showKeys ? Icons.visibility_off : Icons.visibility),
                label: Text(
                  _showKeys ? 'Masquer les clés' : 'Afficher les clés',
                ),
                onPressed: () => setState(() => _showKeys = !_showKeys),
              ),
            ),
          ),

          // ---------------------------------------------- téléchargements
          const SectionTitle('Téléchargements en attente'),
          ListTile(
            leading: downloads.running
                ? const SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.cloud_download_outlined),
            title: Text(
              downloads.running
                  ? (downloads.status ?? 'Téléchargements…')
                  : pending.total == 0
                  ? 'Rien en attente'
                  : '${plural(pending.images, 'image')}, '
                        '${plural(pending.inventories, 'inventaire')}, '
                        '${plural(pending.descriptions, 'description')}',
            ),
            subtitle: (downloads.lastMessage ?? '').isEmpty
                ? const Text(
                    'Relancés automatiquement quand l\'appareil est connecté.',
                  )
                : Text(downloads.lastMessage!),
            trailing: TextButton(
              onPressed: downloads.running || pending.total == 0
                  ? null
                  : () => ref.read(downloadProvider.notifier).run(),
              child: const Text('Télécharger'),
            ),
          ),

          // ------------------------------------------------------ échange
          const SectionTitle('Échange entre PC et téléphone'),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              "Exporte la collection dans une archive .zip, transfère-la (câble USB, "
              "Google Drive, e-mail, partage), puis importe-la sur l'autre appareil : "
              'les deux collections sont fusionnées. L\'archive sert aussi de sauvegarde.',
              style: theme.textTheme.bodyMedium,
            ),
          ),
          CheckboxListTile(
            value: _includePdf,
            onChanged: (v) => setState(() => _includePdf = v ?? false),
            title: const Text('Inclure les PDF'),
            subtitle: const Text(
              'Notices et documents joints (fichier plus lourd)',
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                FilledButton.icon(
                  icon: const Icon(Icons.upload_file),
                  label: const Text('Exporter la collection'),
                  onPressed: _export,
                ),
                FilledButton.tonalIcon(
                  icon: const Icon(Icons.download_for_offline_outlined),
                  label: const Text('Importer une archive'),
                  onPressed: () => _import(replace: false),
                ),
                OutlinedButton.icon(
                  icon: const Icon(Icons.swap_horiz),
                  label: const Text('Remplacer toute la collection'),
                  onPressed: () => _import(replace: true),
                ),
              ],
            ),
          ),

          // -------------------------------------------------- sauvegardes
          const SectionTitle('Sauvegardes automatiques'),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'Une sauvegarde est faite avant chaque import. Les 5 dernières sont conservées.',
              style: theme.textTheme.bodyMedium,
            ),
          ),
          if (_backups.isEmpty)
            const ListTile(title: Text('Aucune sauvegarde pour le moment.'))
          else ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: FilledButton.tonalIcon(
                  icon: const Icon(Icons.restore),
                  label: const Text('Revenir à la sauvegarde précédente'),
                  onPressed: () => _restore(_backups.first),
                ),
              ),
            ),
            for (final b in _backups)
              ListTile(
                leading: const Icon(Icons.history),
                title: Text(formatTimestamp(b.date.millisecondsSinceEpoch)),
                subtitle: Text('${_reason(b.reason)} · ${formatBytes(b.size)}'),
                trailing: TextButton(
                  onPressed: () => _restore(b),
                  child: const Text('Restaurer'),
                ),
              ),
          ],

          // ------------------------------------------------------ marques
          SectionTitle(
            'Marques',
            trailing: TextButton.icon(
              icon: const Icon(Icons.add),
              label: const Text('Ajouter'),
              onPressed: () async {
                final name = await promptText(
                  context,
                  title: 'Nouvelle marque',
                  label: 'Nom',
                );
                if (name == null || name.trim().isEmpty) return;
                final added = await ref.read(databaseProvider).addBrand(name);
                if (!added && context.mounted) {
                  showMessage(context, 'Cette marque existe déjà.');
                }
              },
            ),
          ),
          for (var i = 0; i < brands.length; i++)
            ListTile(
              dense: true,
              leading: const Icon(Icons.sell_outlined),
              title: Text(brands[i].name),
              trailing: PopupMenuButton<String>(
                onSelected: (v) async {
                  final db = ref.read(databaseProvider);
                  final ids = [for (final b in brands) b.id];
                  switch (v) {
                    case 'rename':
                      final name = await promptText(
                        context,
                        title: 'Renommer la marque',
                        initial: brands[i].name,
                      );
                      if (name != null) {
                        await db.renameBrand(brands[i].id, name);
                      }
                    case 'up':
                      ids.insert(i - 1, ids.removeAt(i));
                      await db.reorderBrands(ids);
                    case 'down':
                      ids.insert(i + 1, ids.removeAt(i));
                      await db.reorderBrands(ids);
                    case 'delete':
                      final ok = await confirm(
                        context,
                        title: 'Retirer « ${brands[i].name} » de la liste ?',
                        message:
                            'Les sets de cette marque gardent leur marque.',
                        confirmLabel: 'Retirer',
                      );
                      if (ok) await db.deleteBrand(brands[i].id);
                  }
                },
                itemBuilder: (_) => [
                  const PopupMenuItem(value: 'rename', child: Text('Renommer')),
                  if (i > 0)
                    const PopupMenuItem(value: 'up', child: Text('Monter')),
                  if (i < brands.length - 1)
                    const PopupMenuItem(
                      value: 'down',
                      child: Text('Descendre'),
                    ),
                  const PopupMenuItem(value: 'delete', child: Text('Retirer')),
                ],
              ),
            ),

          // ------------------------------------------------------ export CSV
          const SectionTitle('Export'),
          ListTile(
            leading: const Icon(Icons.table_view_outlined),
            title: const Text('Exporter toute la collection en CSV'),
            subtitle: const Text(
              'Lisible dans Excel : assurance, revente, inventaire',
            ),
            onTap: _exportCsv,
          ),

          // ------------------------------------------------------ à propos
          const SectionTitle('À propos'),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: Text('$appName $appVersion'),
            subtitle: Text(
              'Schéma de données : version ${AppDatabase.currentSchemaVersion}. '
              'Tout fonctionne sans compte ; la collection reste sur tes appareils.',
            ),
          ),
          ListTile(
            leading: const Icon(Icons.folder_outlined),
            title: const Text('Dossier des données'),
            subtitle: SelectableText(paths.root.path),
            trailing: Platform.isWindows
                ? TextButton(
                    onPressed: () => ref
                        .read(filesServiceProvider)
                        .openFolder(paths.root.path),
                    child: const Text('Ouvrir'),
                  )
                : null,
          ),
          const ListTile(
            leading: Icon(Icons.copyright_outlined),
            title: Text('Données des sets : Rebrickable et Brickset'),
            subtitle: Text(
              'Images et inventaires réservés à un usage personnel. LEGO est une '
              'marque déposée du groupe LEGO, qui ne parraine pas cette application.',
            ),
          ),
        ],
      ),
    );
  }

  String _reason(String reason) => switch (reason) {
    'import' => 'Avant un import',
    'remplacement' => 'Avant un remplacement',
    'avant-restauration' => 'Avant une restauration',
    _ => reason,
  };
}

class _KeyField extends StatelessWidget {
  const _KeyField({
    required this.controller,
    required this.label,
    required this.help,
    required this.link,
    required this.obscure,
    required this.onSave,
    required this.onTest,
  });

  final TextEditingController controller;
  final String label;
  final String help;
  final String link;
  final bool obscure;
  final Future<void> Function() onSave;
  final Future<void> Function() onTest;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: controller,
            obscureText: obscure,
            autocorrect: false,
            enableSuggestions: false,
            decoration: InputDecoration(
              labelText: label,
              helperText: help,
              helperMaxLines: 3,
            ),
            onChanged: (_) => onSave(),
          ),
          Wrap(
            spacing: 8,
            children: [
              TextButton(onPressed: onTest, child: const Text('Tester la clé')),
              TextButton(
                onPressed: () => FilesService.openUrl(link),
                child: const Text('Obtenir une clé'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
