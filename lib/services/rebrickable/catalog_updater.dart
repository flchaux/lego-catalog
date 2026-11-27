import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:drift/drift.dart';
import 'package:http/http.dart' as http;

import '../../data/catalog_database.dart';
import '../../data/clock.dart';
import 'csv.dart';

/// Catalogue préparé à partir des fichiers de Rebrickable.
class CatalogData {
  const CatalogData(this.themes, this.sets);

  final List<CatalogThemesCompanion> themes;
  final List<CatalogSetsCompanion> sets;
}

/// Construit le catalogue à partir des fichiers CSV de Rebrickable.
///
/// - themes.csv : id, name, parent_id ;
/// - sets.csv : set_num, name, year, theme_id, num_parts, img_url ;
/// - inventories.csv et inventory_minifigs.csv (facultatifs) : servent
///   uniquement à compter les minifigs de chaque set.
CatalogData buildCatalog({
  required String themesCsv,
  required String setsCsv,
  String? inventoriesCsv,
  String? inventoryMinifigsCsv,
}) {
  final themesTable = CsvTable(themesCsv);
  final tId = themesTable.column('id');
  final tName = themesTable.column('name');
  final tParent = themesTable.optionalColumn('parent_id');
  final themes = <CatalogThemesCompanion>[];
  for (final row in themesTable.rows) {
    final id = int.tryParse(cell(row, tId));
    if (id == null) continue;
    themes.add(
      CatalogThemesCompanion.insert(
        id: Value(id),
        name: cell(row, tName),
        parentId: Value(int.tryParse(cell(row, tParent))),
      ),
    );
  }

  final minifigs = _minifigCounts(inventoriesCsv, inventoryMinifigsCsv);

  final setsTable = CsvTable(setsCsv);
  final sNum = setsTable.column('set_num');
  final sName = setsTable.column('name');
  final sYear = setsTable.optionalColumn('year');
  final sTheme = setsTable.optionalColumn('theme_id');
  final sParts = setsTable.optionalColumn('num_parts');
  final sImg = setsTable.optionalColumn('img_url');
  final sets = <CatalogSetsCompanion>[];
  final seen = <String>{};
  for (final row in setsTable.rows) {
    final num = cell(row, sNum).trim();
    if (num.isEmpty || !seen.add(num.toLowerCase())) continue;
    final name = cell(row, sName).trim();
    final img = cell(row, sImg).trim();
    sets.add(
      CatalogSetsCompanion.insert(
        setNum: num,
        name: name,
        nameSearch: normalizeSearch(name),
        year: Value(int.tryParse(cell(row, sYear))),
        themeId: Value(int.tryParse(cell(row, sTheme))),
        numParts: Value(int.tryParse(cell(row, sParts))),
        minifigCount: Value(
          minifigs == null
              ? null
              : (minifigs.counts[num] ??
                    (minifigs.inventoried.contains(num) ? 0 : null)),
        ),
        imgUrl: Value(img.isEmpty ? null : img),
      ),
    );
  }
  return CatalogData(themes, sets);
}

class _MinifigCounts {
  _MinifigCounts(this.counts, this.inventoried);

  final Map<String, int> counts;
  final Set<String> inventoried;
}

_MinifigCounts? _minifigCounts(String? inventoriesCsv, String? minifigsCsv) {
  if (inventoriesCsv == null || minifigsCsv == null) return null;
  final inv = CsvTable(inventoriesCsv);
  final iId = inv.column('id');
  final iVersion = inv.optionalColumn('version');
  final iSet = inv.column('set_num');
  // Pour chaque set, l'inventaire de plus petite version.
  final bestInventory = <String, (int id, int version)>{};
  for (final row in inv.rows) {
    final id = int.tryParse(cell(row, iId));
    if (id == null) continue;
    final version = int.tryParse(cell(row, iVersion)) ?? 1;
    final setNum = cell(row, iSet);
    final current = bestInventory[setNum];
    if (current == null || version < current.$2) {
      bestInventory[setNum] = (id, version);
    }
  }
  final setOfInventory = {
    for (final e in bestInventory.entries) e.value.$1: e.key,
  };
  final figs = CsvTable(minifigsCsv);
  final fInv = figs.column('inventory_id');
  final fQty = figs.column('quantity');
  final counts = <String, int>{};
  for (final row in figs.rows) {
    final invId = int.tryParse(cell(row, fInv));
    final setNum = invId == null ? null : setOfInventory[invId];
    if (setNum == null) continue;
    counts[setNum] =
        (counts[setNum] ?? 0) + (int.tryParse(cell(row, fQty)) ?? 0);
  }
  return _MinifigCounts(counts, bestInventory.keys.toSet());
}

/// Étape de la mise à jour, pour l'affichage.
typedef CatalogProgress = void Function(String step, double? fraction);

/// Télécharge les fichiers publics de Rebrickable et recharge le catalogue.
class CatalogUpdater {
  CatalogUpdater({
    required this.db,
    required this.client,
    this.baseUrl = 'https://cdn.rebrickable.com/media/downloads/',
  });

  final CatalogDatabase db;
  final http.Client client;
  final String baseUrl;

  Future<int> update({CatalogProgress? onProgress}) async {
    onProgress?.call('Téléchargement des thèmes', null);
    final themes = await _download(
      'themes.csv.gz',
      onProgress,
      'Téléchargement des thèmes',
    );
    final sets = await _download(
      'sets.csv.gz',
      onProgress,
      'Téléchargement de la liste des sets',
    );
    String? inventories;
    String? minifigs;
    try {
      inventories = await _download(
        'inventories.csv.gz',
        onProgress,
        'Téléchargement du nombre de minifigs (1/2)',
      );
      minifigs = await _download(
        'inventory_minifigs.csv.gz',
        onProgress,
        'Téléchargement du nombre de minifigs (2/2)',
      );
    } on Exception {
      // Facultatif : sans ces fichiers, le nombre de minifigs sera
      // récupéré plus tard par l'API Rebrickable.
      inventories = null;
      minifigs = null;
    }
    onProgress?.call('Préparation du catalogue', null);
    final data = buildCatalog(
      themesCsv: themes,
      setsCsv: sets,
      inventoriesCsv: inventories,
      inventoryMinifigsCsv: minifigs,
    );
    if (data.sets.isEmpty) {
      throw const FormatException('Le fichier des sets est vide.');
    }
    onProgress?.call('Enregistrement de ${data.sets.length} sets', null);
    await db.replaceAll(themes: data.themes, sets: data.sets);
    await db.setInfo('updated_at', '${Clock.now()}');
    await db.setInfo('set_count', '${data.sets.length}');
    return data.sets.length;
  }

  Future<String> _download(
    String file,
    CatalogProgress? onProgress,
    String label,
  ) async {
    final request = http.Request('GET', Uri.parse('$baseUrl$file'));
    final response = await client
        .send(request)
        .timeout(const Duration(seconds: 60));
    if (response.statusCode != 200) {
      throw HttpException(
        'Téléchargement de $file impossible (${response.statusCode}).',
      );
    }
    final total = response.contentLength;
    final bytes = BytesBuilder(copy: false);
    var received = 0;
    await for (final chunk in response.stream.timeout(
      const Duration(seconds: 60),
    )) {
      bytes.add(chunk);
      received += chunk.length;
      if (total != null && total > 0) onProgress?.call(label, received / total);
    }
    final raw = bytes.takeBytes();
    final decompressed = file.endsWith('.gz') ? gzip.decode(raw) : raw;
    return utf8.decode(decompressed, allowMalformed: true);
  }
}
