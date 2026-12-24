import 'dart:async';
import 'dart:io';

import 'package:collection_briques/app/app.dart';
import 'package:collection_briques/app/providers.dart';
import 'package:collection_briques/data/catalog_database.dart';
import 'package:collection_briques/data/database.dart';
import 'package:collection_briques/data/queries.dart';
import 'package:collection_briques/features/inventaire/inventory_screen.dart';
import 'package:collection_briques/services/app_paths.dart';
import 'package:collection_briques/services/settings_store.dart';
import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Attend la fin des animations, au plus 20 secondes (simulées).
Future<void> settle(WidgetTester tester) => tester.pumpAndSettle(
  const Duration(milliseconds: 100),
  EnginePhase.sendSemanticsUpdate,
  const Duration(seconds: 20),
);

/// Application de test avec une base en mémoire.
class TestApp {
  TestApp(this.root)
    : db = AppDatabase.memory(),
      catalog = CatalogDatabase.memory();

  final Directory root;
  final AppDatabase db;
  final CatalogDatabase catalog;

  Future<void> pump(
    WidgetTester tester, {
    Size size = const Size(420, 860),
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    final paths = AppPaths(root);
    await tester.runAsync(paths.ensureFolders);
    await tester.pumpWidget(
      ProviderScope(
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
      ),
    );
    await settle(tester);
  }

  /// Démonte l'application et ferme les bases (dans la zone du test).
  Future<void> close(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
    await db.close();
    await catalog.close();
    await tester.pump(const Duration(seconds: 1));
    tester.view.reset();
  }
}

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  late Directory root;

  setUp(
    () => root = Directory.systemTemp.createTempSync('briquotheque_widget'),
  );
  tearDown(() => root.deleteSync(recursive: true));

  testWidgets('collection vide puis set affiché avec ses totaux', (
    tester,
  ) async {
    final app = TestApp(root);
    await app.pump(tester);
    expect(find.text('Briquothèque'), findsOneWidget);
    expect(find.text('Ta collection est vide'), findsOneWidget);
    expect(find.text('Ajouter un set'), findsWidgets);

    final setId = await app.db.createSet(
      const SetsCompanion(
        setNumber: Value('75192-1'),
        name: Value('Millennium Falcon'),
        theme: Value('Star Wars'),
        year: Value(2017),
        pieceCount: Value(7541),
      ),
    );
    await app.db.createCopy(
      setId,
      const CopiesCompanion(
        condition: Value('neuf_scelle'),
        purchasePriceCents: Value(79999),
        estimatedValueCents: Value(120000),
      ),
    );
    await settle(tester);
    expect(find.text('75192-1 · Millennium Falcon'), findsOneWidget);
    expect(
      find.textContaining('Star Wars · 2017 · Neuf scellé'),
      findsOneWidget,
    );
    expect(find.textContaining('7 541 pièces'), findsOneWidget);
    expect(find.textContaining('Estimé 1 200,00'), findsOneWidget);

    // Ouverture de la fiche (téléphone : par-dessus la liste).
    await tester.tap(find.text('75192-1 · Millennium Falcon'));
    await settle(tester);
    expect(find.text('Exemplaires (1)'), findsOneWidget);
    expect(find.text('Voir sur BrickLink'), findsOneWidget);
    await app.close(tester);
  });

  testWidgets("sur PC, la fiche s'affiche à côté de la liste", (tester) async {
    final app = TestApp(root);
    final setId = await app.db.createSet(
      const SetsCompanion(
        setNumber: Value('10497-1'),
        name: Value('Galaxy Explorer'),
      ),
    );
    await app.db.createCopy(setId, const CopiesCompanion());
    await app.pump(tester, size: const Size(1300, 800));
    expect(find.textContaining('Choisis un set'), findsOneWidget);
    await tester.tap(find.text('10497-1 · Galaxy Explorer'));
    await settle(tester);
    expect(find.text('Exemplaires (1)'), findsOneWidget);
    // La liste reste visible à gauche.
    expect(find.text('10497-1 · Galaxy Explorer'), findsOneWidget);
    await app.close(tester);
  });

  testWidgets('réglages : sections principales', (tester) async {
    final app = TestApp(root);
    await app.pump(tester, size: const Size(500, 1400));
    await tester.tap(find.byTooltip('Plus'));
    await settle(tester);
    await tester.tap(find.widgetWithText(ListTile, 'Réglages'));
    await settle(tester);
    expect(find.text('Catalogue Rebrickable'), findsOneWidget);
    expect(find.text('Clés API'), findsOneWidget);
    expect(find.text('Mettre à jour le catalogue'), findsOneWidget);
    await tester.dragUntilVisible(
      find.text('Exporter la collection'),
      find.byType(ListView).last,
      const Offset(0, -300),
    );
    expect(find.text('Inclure les PDF'), findsOneWidget);
    expect(find.text('Importer une archive'), findsOneWidget);
    await app.close(tester);
  });
  testWidgets('inventaire : tri par couleur par défaut, puis par nom', (
    tester,
  ) async {
    final app = TestApp(root);
    final setId = await app.db.createSet(
      const SetsCompanion(
        setNumber: Value('75192-1'),
        name: Value('Millennium Falcon'),
        source: Value('rebrickable'),
        inventoryLoaded: Value(true),
      ),
    );
    final copyId = await app.db.createCopy(setId, const CopiesCompanion());
    await app.db.replaceInventory(setId, const [
      InventoryPart(
        partNum: '3001',
        partName: 'Brick 2 x 4',
        colorId: 4,
        colorName: 'Red',
        colorRgb: 'C91A09',
        quantity: 2,
      ),
      InventoryPart(
        partNum: '3023',
        partName: 'Plate 1 x 2',
        colorId: 0,
        colorName: 'Black',
        colorRgb: '05131D',
        quantity: 10,
      ),
      InventoryPart(
        partNum: '3069b',
        partName: 'Tile 1 x 2',
        colorId: 4,
        colorName: 'Red',
        colorRgb: 'C91A09',
        quantity: 3,
      ),
    ]);
    await app.pump(tester, size: const Size(420, 900));
    final navigator = tester.state<NavigatorState>(
      find.byType(Navigator).first,
    );
    navigator.push(
      MaterialPageRoute<void>(
        builder: (_) => InventoryScreen(setId: setId, copyId: copyId),
      ),
    );
    await settle(tester);

    // Par défaut : groupes de couleur, le noir avant le rouge.
    double top(String text) => tester.getTopLeft(find.text(text)).dy;
    expect(find.textContaining('tri par couleur'), findsOneWidget);
    // Titres de groupe : couleur et nombre de pièces du groupe.
    expect(find.text('10 pièces'), findsOneWidget);
    expect(find.text('5 pièces'), findsOneWidget);
    expect(top('10 pièces'), lessThan(top('5 pièces')));
    expect(top('Plate 1 x 2'), lessThan(top('Brick 2 x 4')));

    // Tri par nom : plus de titres de couleur, ordre alphabétique.
    await tester.tap(find.byTooltip('Trier'));
    await settle(tester);
    await tester.tap(find.text('Nom (alphabétique)'));
    await settle(tester);
    expect(find.textContaining('tri par nom'), findsOneWidget);
    expect(find.text('10 pièces'), findsNothing);
    expect(top('Brick 2 x 4'), lessThan(top('Plate 1 x 2')));
    expect(top('Plate 1 x 2'), lessThan(top('Tile 1 x 2')));
    await app.close(tester);
  });
}
