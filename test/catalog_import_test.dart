import 'dart:convert';
import 'dart:io';

import 'package:collection_briques/data/catalog_database.dart';
import 'package:collection_briques/services/rebrickable/catalog_updater.dart';
import 'package:collection_briques/services/rebrickable/csv.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

const themesCsv = '''id,name,parent_id
158,Star Wars,
171,Ultimate Collector Series,158
1,Technic,
2,Arctic Technic,1
3,Sous-sous-thème,2
''';

const setsCsv = '''set_num,name,year,theme_id,num_parts,img_url
75192-1,Millennium Falcon,2017,171,7541,https://cdn.rebrickable.com/media/sets/75192-1/1.jpg
75192-2,"Millennium Falcon, édition ""spéciale""",2019,171,7541,
10497-1,Galaxy Explorer,2022,1,1254,https://cdn.rebrickable.com/media/sets/10497-1/2.jpg
8880-1,Super Car,1994,3,1343,
''';

const inventoriesCsv = '''id,version,set_num
10,1,75192-1
11,2,75192-1
12,1,10497-1
''';

const inventoryMinifigsCsv = '''inventory_id,fig_num,quantity
10,fig-000001,1
10,fig-000002,2
11,fig-000003,9
12,fig-000004,4
''';

void main() {
  group('lecture CSV', () {
    test('champs entre guillemets, virgules et guillemets doublés', () {
      final rows = parseCsv('a,"b,c","d ""e"""\r\n1,2,3\n');
      expect(rows, [
        ['a', 'b,c', 'd "e"'],
        ['1', '2', '3'],
      ]);
    });

    test('retour à la ligne dans un champ et dernière ligne sans fin', () {
      final rows = parseCsv('x,"ligne 1\nligne 2"\ny,z');
      expect(rows, [
        ['x', 'ligne 1\nligne 2'],
        ['y', 'z'],
      ]);
    });

    test('champs vides et marque BOM', () {
      final rows = parseCsv('﻿a,,c\n,,\n');
      expect(rows, [
        ['a', '', 'c'],
        ['', '', ''],
      ]);
    });
  });

  group('construction du catalogue', () {
    late CatalogDatabase db;

    setUp(() async {
      db = CatalogDatabase.memory();
      final data = buildCatalog(
        themesCsv: themesCsv,
        setsCsv: setsCsv,
        inventoriesCsv: inventoriesCsv,
        inventoryMinifigsCsv: inventoryMinifigsCsv,
      );
      await db.replaceAll(themes: data.themes, sets: data.sets);
    });

    tearDown(() => db.close());

    test('thème, sous-thème et nombre de minifigs', () async {
      final hit = await db.byNumber('75192');
      expect(hit, isNotNull);
      expect(hit!.setNum, '75192-1');
      expect(hit.theme, 'Star Wars');
      expect(hit.subtheme, 'Ultimate Collector Series');
      expect(hit.numParts, 7541);
      expect(hit.year, 2017);
      // Inventaire de version 1 seulement : 1 + 2 minifigs.
      expect(hit.minifigCount, 3);
      expect(hit.imgUrl, contains('75192-1'));

      final technic = await db.byNumber('10497-1');
      expect(technic!.theme, 'Technic');
      expect(technic.subtheme, isNull);
      expect(technic.minifigCount, 4);

      // Thème à trois niveaux : thème racine et thème propre du set.
      final deep = await db.byNumber('8880-1');
      expect(deep!.theme, 'Technic');
      expect(deep.subtheme, 'Sous-sous-thème');
      // Set sans inventaire : nombre inconnu.
      expect(deep.minifigCount, isNull);
    });

    test('les variantes d\'un même numéro sont distinguées', () async {
      final hits = await db.search('75192');
      expect(hits.map((h) => h.setNum), ['75192-1', '75192-2']);
      expect(hits[1].name, 'Millennium Falcon, édition "spéciale"');
    });

    test(
      'recherche par nom, sans tenir compte des accents ni de la casse',
      () async {
        expect((await db.search('EDITION SPECIALE')).single.setNum, '75192-2');
        expect((await db.search('galaxy')).single.setNum, '10497-1');
        expect(await db.search(''), isEmpty);
        expect(await db.setCount(), 4);
      },
    );
  });

  test('mise à jour complète depuis les fichiers compressés', () async {
    final files = {
      'themes.csv.gz': themesCsv,
      'sets.csv.gz': setsCsv,
      'inventories.csv.gz': inventoriesCsv,
      'inventory_minifigs.csv.gz': inventoryMinifigsCsv,
    };
    final client = MockClient((request) async {
      final name = request.url.pathSegments.last;
      final content = files[name];
      if (content == null) return http.Response('absent', 404);
      return http.Response.bytes(gzip.encode(utf8.encode(content)), 200);
    });
    final db = CatalogDatabase.memory();
    final steps = <String>[];
    final count = await CatalogUpdater(
      db: db,
      client: client,
      baseUrl: 'https://exemple.test/downloads/',
    ).update(onProgress: (step, _) => steps.add(step));
    expect(count, 4);
    expect(await db.setCount(), 4);
    expect(await db.info('set_count'), '4');
    expect(await db.info('updated_at'), isNotNull);
    expect(steps, isNotEmpty);
    expect((await db.byNumber('75192-1'))!.minifigCount, 3);
    await db.close();
  });

  test(
    'sans les fichiers de minifigs, le catalogue reste utilisable',
    () async {
      final client = MockClient((request) async {
        final name = request.url.pathSegments.last;
        final content = {
          'themes.csv.gz': themesCsv,
          'sets.csv.gz': setsCsv,
        }[name];
        if (content == null) return http.Response('absent', 404);
        return http.Response.bytes(gzip.encode(utf8.encode(content)), 200);
      });
      final db = CatalogDatabase.memory();
      await CatalogUpdater(
        db: db,
        client: client,
        baseUrl: 'https://x.test/',
      ).update();
      expect((await db.byNumber('75192-1'))!.minifigCount, isNull);
      await db.close();
    },
  );

  test('normalisation pour la recherche', () {
    expect(
      normalizeSearch('  Château, "Œuvre"  75192-1 '),
      'chateau oeuvre 75192 1',
    );
  });
}
