import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';

part 'catalog_database.g.dart';

/// Liste des sets du catalogue Rebrickable (copie locale pour la recherche).
@DataClassName('CatalogSet')
class CatalogSets extends Table {
  TextColumn get setNum => text()();
  TextColumn get name => text()();

  /// Nom en minuscules, sans accents, pour la recherche.
  TextColumn get nameSearch => text()();
  IntColumn get year => integer().nullable()();
  IntColumn get themeId => integer().nullable()();
  IntColumn get numParts => integer().nullable()();
  IntColumn get minifigCount => integer().nullable()();
  TextColumn get imgUrl => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {setNum};
}

/// Thèmes Rebrickable (un thème peut avoir un parent).
@DataClassName('CatalogTheme')
class CatalogThemes extends Table {
  IntColumn get id => integer()();
  TextColumn get name => text()();
  IntColumn get parentId => integer().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Informations sur la dernière mise à jour du catalogue.
@DataClassName('CatalogInfoEntry')
class CatalogInfo extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column<Object>> get primaryKey => {key};
}

/// Résultat de recherche : un set du catalogue avec son thème et sous-thème.
class CatalogHit {
  const CatalogHit({
    required this.setNum,
    required this.name,
    this.year,
    this.theme,
    this.subtheme,
    this.numParts,
    this.minifigCount,
    this.imgUrl,
  });

  final String setNum;
  final String name;
  final int? year;
  final String? theme;
  final String? subtheme;
  final int? numParts;
  final int? minifigCount;
  final String? imgUrl;
}

/// Base du catalogue (fichier catalog.sqlite), séparée de la collection.
///
/// Ce n'est qu'une copie de recherche des fichiers publics de Rebrickable :
/// elle n'est ni exportée ni fusionnée, et se reconstruit à chaque mise à jour.
@DriftDatabase(tables: [CatalogSets, CatalogThemes, CatalogInfo])
class CatalogDatabase extends _$CatalogDatabase {
  CatalogDatabase(super.e);

  factory CatalogDatabase.open(File file) =>
      CatalogDatabase(NativeDatabase.createInBackground(file));

  factory CatalogDatabase.memory() => CatalogDatabase(NativeDatabase.memory());

  @override
  int get schemaVersion => 1;

  Future<String?> info(String key) async {
    final row = await (select(
      catalogInfo,
    )..where((t) => t.key.equals(key))).getSingleOrNull();
    return row?.value;
  }

  Future<void> setInfo(String key, String value) => into(
    catalogInfo,
  ).insertOnConflictUpdate(CatalogInfoCompanion.insert(key: key, value: value));

  Future<int> setCount() async {
    final count = catalogSets.setNum.count();
    final row = await (selectOnly(
      catalogSets,
    )..addColumns([count])).getSingle();
    return row.read(count) ?? 0;
  }

  /// Remplace tout le contenu du catalogue.
  Future<void> replaceAll({
    required List<CatalogThemesCompanion> themes,
    required List<CatalogSetsCompanion> sets,
  }) async {
    await transaction(() async {
      await delete(catalogSets).go();
      await delete(catalogThemes).go();
      await batch((b) {
        b.insertAll(catalogThemes, themes);
        b.insertAll(catalogSets, sets);
      });
    });
  }

  /// Cherche par numéro (75192, 75192-1) ou par une partie du nom.
  Future<List<CatalogHit>> search(String query, {int limit = 80}) async {
    final number = query.trim().toLowerCase();
    final name = normalizeSearch(query);
    if (number.isEmpty) return const [];
    final rows = await customSelect(
      'SELECT * FROM catalog_sets '
      'WHERE lower(set_num) LIKE ?1 OR (?2 <> \'\' AND name_search LIKE ?3) '
      'ORDER BY '
      '  CASE WHEN lower(set_num) = ?4 OR lower(set_num) = ?5 THEN 0 '
      '       WHEN lower(set_num) LIKE ?1 THEN 1 ELSE 2 END, '
      '  year DESC, set_num '
      'LIMIT ?6',
      variables: [
        Variable.withString('$number%'),
        Variable.withString(name),
        Variable.withString('%$name%'),
        Variable.withString(number),
        Variable.withString('$number-1'),
        Variable.withInt(limit),
      ],
      readsFrom: {catalogSets},
    ).map((row) => catalogSets.map(row.data)).get();
    return _withThemes(rows);
  }

  /// Fiche exacte d'un numéro (75192-1). Sans suffixe, prend la version 1.
  Future<CatalogHit?> byNumber(String setNumber) async {
    final n = setNumber.trim().toLowerCase();
    final candidates = n.contains('-') ? [n] : [n, '$n-1'];
    for (final c in candidates) {
      final row = await (select(
        catalogSets,
      )..where((t) => t.setNum.lower().equals(c))).getSingleOrNull();
      if (row != null) return (await _withThemes([row])).first;
    }
    return null;
  }

  Future<List<CatalogHit>> _withThemes(List<CatalogSet> rows) async {
    final themes = {for (final t in await select(catalogThemes).get()) t.id: t};
    return [
      for (final r in rows)
        () {
          final names = themeAndSubtheme(r.themeId, themes);
          return CatalogHit(
            setNum: r.setNum,
            name: r.name,
            year: r.year,
            theme: names.$1,
            subtheme: names.$2,
            numParts: r.numParts,
            minifigCount: r.minifigCount,
            imgUrl: r.imgUrl,
          );
        }(),
    ];
  }
}

/// Thème et sous-thème d'un set : le thème est l'ancêtre le plus haut, le
/// sous-thème est le thème propre du set quand il a un parent.
(String?, String?) themeAndSubtheme(
  int? themeId,
  Map<int, CatalogTheme> themes,
) {
  if (themeId == null) return (null, null);
  final own = themes[themeId];
  if (own == null) return (null, null);
  var root = own;
  final seen = <int>{own.id};
  while (root.parentId != null) {
    final parent = themes[root.parentId];
    if (parent == null || !seen.add(parent.id)) break;
    root = parent;
  }
  if (identical(root, own)) return (own.name, null);
  return (root.name, own.name);
}

/// Minuscules sans accents ni ponctuation, espaces réduits : sert à
/// comparer des noms (« Château, "spécial" » devient « chateau special »).
String normalizeSearch(String input) {
  const from = 'àâäáãåçéèêëíìîïñóòôöõúùûüýÿ';
  const to = 'aaaaaaceeeeiiiinooooouuuuyy';
  final buffer = StringBuffer();
  for (final rune in input.toLowerCase().runes) {
    final ch = String.fromCharCode(rune);
    if (ch == 'œ') {
      buffer.write('oe');
      continue;
    }
    if (ch == 'æ') {
      buffer.write('ae');
      continue;
    }
    final i = from.indexOf(ch);
    final mapped = i >= 0 ? to[i] : ch;
    final code = mapped.codeUnitAt(0);
    final alnum =
        (code >= 0x30 && code <= 0x39) || (code >= 0x61 && code <= 0x7a);
    buffer.write(alnum ? mapped : ' ');
  }
  return buffer.toString().replaceAll(RegExp(r'\s+'), ' ').trim();
}
