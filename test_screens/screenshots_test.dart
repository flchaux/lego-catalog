// Captures d'écran de contrôle (hors tests automatiques du workflow).
// Usage : flutter test --update-goldens test_screens/screenshots_test.dart
// Les images sont écrites dans test_screens/goldens/.
import 'dart:async';
import 'dart:io';

import 'package:collection_briques/app/app.dart';
import 'package:collection_briques/app/providers.dart';
import 'package:collection_briques/data/catalog_database.dart';
import 'package:collection_briques/data/database.dart';
import 'package:collection_briques/data/ids.dart';
import 'package:collection_briques/data/queries.dart';
import 'package:collection_briques/features/ajout/add_set_screen.dart';
import 'package:collection_briques/features/exemplaire/copy_screen.dart';
import 'package:collection_briques/features/inventaire/inventory_screen.dart';
import 'package:collection_briques/features/reglages/settings_screen.dart';
import 'package:collection_briques/services/app_paths.dart';
import 'package:collection_briques/services/settings_store.dart';
import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:material_ui/material_ui.dart';

/// Polices Roboto et icônes Material fournies avec le SDK Flutter
/// (flutter_tester se trouve dans `bin/cache/artifacts/engine/<plateforme>/`).
String get fontDir {
  const fromDefine = String.fromEnvironment('FONT_DIR');
  if (fromDefine.isNotEmpty) return fromDefine;
  final artifacts = File(Platform.resolvedExecutable).parent.parent.parent;
  return '${artifacts.path}/material_fonts';
}

Future<void> loadFonts() async {
  ByteData data(String name) => ByteData.view(
    Uint8List.fromList(File('$fontDir/$name').readAsBytesSync()).buffer,
  );
  final roboto = FontLoader('Roboto')
    ..addFont(Future.value(data('Roboto-Regular.ttf')))
    ..addFont(Future.value(data('Roboto-Medium.ttf')))
    ..addFont(Future.value(data('Roboto-Bold.ttf')));
  await roboto.load();
  final icons = FontLoader('MaterialIcons')
    ..addFont(Future.value(data('MaterialIcons-Regular.otf')));
  await icons.load();
}

Future<void> settle(WidgetTester tester) => tester.pumpAndSettle(
  const Duration(milliseconds: 100),
  EnginePhase.sendSemanticsUpdate,
  const Duration(seconds: 20),
);

/// Image factice d'un set (dégradé coloré).
Uint8List fakeImage(int r, int g, int b) {
  final image = img.Image(width: 400, height: 300);
  for (var y = 0; y < 300; y++) {
    for (var x = 0; x < 400; x++) {
      image.setPixelRgb(x, y, (r + x ~/ 8) % 256, (g + y ~/ 6) % 256, b);
    }
  }
  img.fillRect(
    image,
    x1: 120,
    y1: 90,
    x2: 280,
    y2: 210,
    color: img.ColorRgb8(250, 240, 220),
  );
  return Uint8List.fromList(img.encodeJpg(image));
}

class Fixture {
  Fixture(this.root);

  final Directory root;
  final db = AppDatabase.memory();
  final catalog = CatalogDatabase.memory();
  late final AppPaths paths = AppPaths(root);
  late String falconId;
  late String falconCopy;

  Future<void> seedFiles() async {
    await paths.ensureFolders();
    await File('${root.path}/images/falcon.jpg')
        .writeAsBytes(fakeImage(120, 120, 130));
    await File('${root.path}/images/galaxy.jpg')
        .writeAsBytes(fakeImage(30, 60, 160));
    await File('${root.path}/images/lambo.jpg')
        .writeAsBytes(fakeImage(200, 120, 20));
    await File('${root.path}/photos/p1.jpg')
        .writeAsBytes(fakeImage(90, 140, 90));
  }

  Future<void> seedDb() async {
    falconId = await db.createSet(
      const SetsCompanion(
        setNumber: Value('75192-1'),
        name: Value('Millennium Falcon'),
        theme: Value('Star Wars'),
        subtheme: Value('Ultimate Collector Series'),
        year: Value(2017),
        pieceCount: Value(7541),
        minifigCount: Value(8),
        description: Value(
          'Le vaisseau le plus rapide de la galaxie, avec ses canons, son radar '
          'et son cockpit détaillé.',
        ),
        imagePath: Value('images/falcon.jpg'),
        source: Value('rebrickable'),
        inventoryLoaded: Value(true),
        bricksetChecked: Value(true),
      ),
      id: Ids.catalogSet('75192-1'),
    );
    falconCopy = await db.createCopy(
      falconId,
      const CopiesCompanion(
        origin: Value('achat_neuf'),
        purchasePlace: Value('Lego Store Lyon'),
        purchaseDate: Value('2017-10-01'),
        purchasePriceCents: Value(79999),
        estimatedValueCents: Value(110000),
        condition: Value('neuf_scelle'),
        boxState: Value('scellee'),
        instructionsState: Value('bon_etat'),
        storageLocation: Value('Grenier, étagère 2'),
      ),
    );
    await db.createCopy(
      falconId,
      const CopiesCompanion(
        origin: Value('achat_occasion'),
        purchasePriceCents: Value(55000),
        estimatedValueCents: Value(70000),
        condition: Value('monte'),
        stickersApplied: Value(true),
      ),
    );
    await db.addPhoto(falconCopy, 'photos/p1.jpg');
    await db.addAttachment(
      copyId: falconCopy,
      kind: 'pdf',
      label: 'Notice livret 1',
      filePath: 'files/absent.pdf',
      fileSize: 31457280,
    );
    await db.addAttachment(
      copyId: falconCopy,
      kind: 'video',
      label: 'Vidéo de montage',
      url: 'https://www.youtube.com/watch?v=exemple',
    );
    await db.replaceInventory(falconId, const [
      InventoryPart(
        partNum: '3001',
        partName: 'Brick 2 x 4',
        colorId: 71,
        colorName: 'Light Bluish Gray',
        colorRgb: 'A0A5A9',
        quantity: 24,
        blPartId: '3001',
        blColorId: 86,
      ),
      InventoryPart(
        partNum: '3023',
        partName: 'Plate 1 x 2',
        colorId: 72,
        colorName: 'Dark Bluish Gray',
        colorRgb: '6C6E68',
        quantity: 112,
        blPartId: '3023',
        blColorId: 85,
      ),
      InventoryPart(
        partNum: '3069b',
        partName: 'Tile 1 x 2 with Groove',
        colorId: 0,
        colorName: 'Black',
        colorRgb: '05131D',
        quantity: 40,
        blPartId: '3069b',
        blColorId: 11,
      ),
      InventoryPart(
        partNum: '973pr1',
        partName: 'Torso Han Solo',
        colorId: 15,
        colorName: 'White',
        colorRgb: 'FFFFFF',
        quantity: 1,
      ),
      InventoryPart(
        partNum: '3001',
        partName: 'Brick 2 x 4',
        colorId: 71,
        colorName: 'Light Bluish Gray',
        colorRgb: 'A0A5A9',
        quantity: 2,
        isSpare: true,
        blPartId: '3001',
        blColorId: 86,
      ),
    ]);
    final parts = await db.setPartsOf(falconId);
    await db.setMissing(falconCopy, parts[1], 3);

    final galaxy = await db.createSet(
      const SetsCompanion(
        setNumber: Value('10497-1'),
        name: Value('Galaxy Explorer'),
        theme: Value('Icons'),
        year: Value(2022),
        pieceCount: Value(1254),
        imagePath: Value('images/galaxy.jpg'),
        source: Value('rebrickable'),
      ),
    );
    await db.createCopy(
      galaxy,
      const CopiesCompanion(
        condition: Value('monte'),
        purchasePriceCents: Value(9999),
        estimatedValueCents: Value(12000),
      ),
    );
    final lambo = await db.createSet(
      const SetsCompanion(
        setNumber: Value('42115-1'),
        name: Value('Lamborghini Sián FKP 37'),
        theme: Value('Technic'),
        year: Value(2020),
        pieceCount: Value(3696),
        imagePath: Value('images/lambo.jpg'),
      ),
    );
    await db.createCopy(
      lambo,
      const CopiesCompanion(
        status: Value('souhaite'),
        estimatedValueCents: Value(38000),
      ),
    );
    final cobi = await db.createSet(
      const SetsCompanion(
        brand: Value('Cobi'),
        setNumber: Value('2400'),
        name: Value('Char Sherman M4A1'),
        theme: Value('Histoire'),
        year: Value(2019),
        pieceCount: Value(520),
      ),
    );
    await db.createCopy(
      cobi,
      const CopiesCompanion(
        condition: Value('demonte_vrac'),
        purchasePriceCents: Value(4500),
      ),
    );

    await catalog.replaceAll(
      themes: [
        CatalogThemesCompanion.insert(id: const Value(158), name: 'Star Wars'),
        CatalogThemesCompanion.insert(
          id: const Value(171),
          name: 'Ultimate Collector Series',
          parentId: const Value(158),
        ),
      ],
      sets: [
        for (final (num, name, year, parts) in [
          ('75192-1', 'Millennium Falcon', 2017, 7541),
          ('75192-2', 'Millennium Falcon (réédition)', 2023, 7541),
          ('75375-1', 'Millennium Falcon', 2024, 921),
        ])
          CatalogSetsCompanion.insert(
            setNum: num,
            name: name,
            nameSearch: normalizeSearch(name),
            year: Value(year),
            themeId: const Value(171),
            numParts: Value(parts),
          ),
      ],
    );
    await catalog.setInfo(
      'updated_at',
      '${DateTime(2026, 11, 27, 18).millisecondsSinceEpoch}',
    );
  }

  Widget app() => ProviderScope(
    overrides: [
      appPathsProvider.overrideWithValue(paths),
      databaseProvider.overrideWithValue(db),
      catalogDbProvider.overrideWithValue(catalog),
      settingsStoreProvider.overrideWithValue(
        SettingsStore(File('${root.path}/settings.json')),
      ),
      downloadTimerProvider.overrideWithValue(Timer(Duration.zero, () {})),
    ],
    child: const BriquothequeApp(),
  );
}

Future<void> precacheAll(WidgetTester tester, Fixture f) async {
  final context = tester.element(find.byType(Scaffold).first);
  await tester.runAsync(() async {
    for (final name in [
      'images/falcon.jpg',
      'images/galaxy.jpg',
      'images/lambo.jpg',
      'photos/p1.jpg',
    ]) {
      await precacheImage(FileImage(File(f.paths.absolute(name))), context);
    }
  });
  await tester.pump();
}

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  Future<Fixture> start(WidgetTester tester, Size size) async {
    await loadFonts();
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    final root = Directory.systemTemp.createTempSync('screens');
    final f = Fixture(root);
    await tester.runAsync(f.seedFiles);
    await f.seedDb();
    await tester.pumpWidget(f.app());
    await settle(tester);
    await precacheAll(tester, f);
    await settle(tester);
    return f;
  }

  Future<void> shot(String name) => expectLater(
    find.byType(MaterialApp),
    matchesGoldenFile('goldens/$name.png'),
  );

  Future<void> finish(WidgetTester tester, Fixture f) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
    await f.db.close();
    await f.catalog.close();
    await tester.pump(const Duration(seconds: 1));
    tester.view.reset();
  }

  testWidgets('telephone', (tester) async {
    final f = await start(tester, const Size(412, 900));
    await tester.tap(find.text('Tous'));
    await settle(tester);
    await shot('01-liste-telephone');

    await tester.tap(find.byTooltip('Afficher en grille'));
    await settle(tester);
    await precacheAll(tester, f);
    await shot('02-grille-telephone');
    await tester.tap(find.byTooltip('Afficher en liste'));
    await settle(tester);

    await tester.tap(find.text('75192-1 · Millennium Falcon'));
    await settle(tester);
    await precacheAll(tester, f);
    await shot('03-fiche-set');

    final nav = tester.state<NavigatorState>(find.byType(Navigator).first);
    nav.push(
      MaterialPageRoute<void>(builder: (_) => CopyScreen(copyId: f.falconCopy)),
    );
    await settle(tester);
    await precacheAll(tester, f);
    await shot('04-exemplaire');

    nav.push(
      MaterialPageRoute<void>(
        builder: (_) =>
            InventoryScreen(setId: f.falconId, copyId: f.falconCopy),
      ),
    );
    await settle(tester);
    await shot('05-inventaire');
    await tester.tap(find.byTooltip('Trier'));
    await settle(tester);
    await shot('05b-inventaire-tri');
    await tester.tap(find.text('Nom (alphabétique)'));
    await settle(tester);
    await shot('05c-inventaire-par-nom');

    nav.push(MaterialPageRoute<void>(builder: (_) => const AddSetScreen()));
    await settle(tester);
    await tester.enterText(find.byType(TextField).first, '75192');
    await tester.pump(const Duration(milliseconds: 400));
    await settle(tester);
    await shot('06-ajout');

    nav.push(MaterialPageRoute<void>(builder: (_) => const SettingsScreen()));
    await settle(tester);
    await shot('07-reglages');
    await finish(tester, f);
  });

  testWidgets('pc', (tester) async {
    final f = await start(tester, const Size(1366, 800));
    await tester.tap(find.text('75192-1 · Millennium Falcon'));
    await settle(tester);
    await precacheAll(tester, f);
    await shot('08-pc');
    await finish(tester, f);
  });
}
