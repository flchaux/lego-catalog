import 'package:collection_briques/data/clock.dart';
import 'package:collection_briques/data/database.dart';
import 'package:collection_briques/data/ids.dart';
import 'package:collection_briques/data/queries.dart';
import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  var fakeNow = 1000000;

  setUp(() {
    fakeNow = 1000000;
    Clock.nowMs = () => fakeNow;
    db = AppDatabase.memory();
  });

  tearDown(() async {
    await db.close();
    Clock.nowMs = () => DateTime.now().millisecondsSinceEpoch;
  });

  test(
    'la table meta porte la version du schéma et un identifiant appareil',
    () async {
      expect(await db.storedSchemaVersion(), AppDatabase.currentSchemaVersion);
      final device = await db.deviceId();
      expect(device, isNotEmpty);
      // Le même identifiant est conservé.
      expect(await db.deviceId(), device);
    },
  );

  test('les marques par défaut ont un identifiant stable', () async {
    final brands = await db.allBrands();
    expect(brands.map((b) => b.name), defaultBrands);
    expect(brands.first.id, Ids.brand('Lego'));
    expect(brands.first.updatedAt, 0);
    // Un second appareil obtient les mêmes identifiants.
    final other = AppDatabase.memory();
    final otherBrands = await other.allBrands();
    expect(otherBrands.map((b) => b.id), brands.map((b) => b.id));
    await other.close();
  });

  test('toutes les tables ont id, updated_at et deleted', () async {
    for (final table in [...db.syncedTables, db.meta]) {
      final names = table.$columns.map((c) => c.name).toSet();
      expect(
        names,
        containsAll(['id', 'updated_at', 'deleted']),
        reason: table.actualTableName,
      );
    }
  });

  test('créer, modifier et supprimer un set sans effacer de ligne', () async {
    final setId = await db.createSet(
      const SetsCompanion(
        setNumber: Value('75192-1'),
        name: Value('Millennium Falcon'),
        theme: Value('Star Wars'),
        year: Value(2017),
        pieceCount: Value(7541),
      ),
    );
    final copyId = await db.createCopy(
      setId,
      const CopiesCompanion(status: Value('possede')),
    );
    await db.addPhoto(copyId, 'photos/a.jpg');
    await db.addAttachment(
      copyId: copyId,
      kind: 'lien',
      label: 'Notice',
      url: 'https://example.org',
    );

    var set = await db.getSet(setId);
    expect(set!.updatedAt, 1000000);

    fakeNow = 2000000;
    await db.updateSet(setId, const SetsCompanion(name: Value('Faucon')));
    set = await db.getSet(setId);
    expect(set!.name, 'Faucon');
    expect(set.updatedAt, 2000000);

    fakeNow = 3000000;
    await db.deleteSet(setId);
    expect(await db.getSet(setId), isNull);
    expect(await db.getCopy(copyId), isNull);

    // Les lignes existent toujours, marquées supprimées.
    final rawSet = await (db.select(
      db.sets,
    )..where((t) => t.id.equals(setId))).getSingle();
    expect(rawSet.deleted, isTrue);
    expect(rawSet.updatedAt, 3000000);
    final rawPhotos = await db.select(db.photos).get();
    expect(rawPhotos.single.deleted, isTrue);
    final rawAttachments = await db.select(db.attachments).get();
    expect(rawAttachments.single.deleted, isTrue);
  });

  test("l'horodatage avance même si l'horloge recule", () async {
    final setId = await db.createSet(
      const SetsCompanion(setNumber: Value('1-1'), name: Value('A')),
    );
    fakeNow = 500; // horloge remise en arrière
    await db.updateSet(setId, const SetsCompanion(name: Value('B')));
    final set = await db.getSet(setId);
    expect(set!.updatedAt, 1000001);
  });

  test(
    'un set du catalogue supprimé puis ajouté de nouveau est restauré',
    () async {
      final id = Ids.catalogSet('10497-1');
      await db.createSet(
        const SetsCompanion(setNumber: Value('10497-1'), name: Value('Galaxy')),
        id: id,
      );
      await db.deleteSet(id);
      expect(await db.getSet(id), isNull);
      fakeNow = 5000000;
      final again = await db.createSet(
        const SetsCompanion(setNumber: Value('10497-1'), name: Value('Galaxy')),
        id: id,
      );
      expect(again, id);
      final set = await db.getSet(id);
      expect(set, isNotNull);
      expect(set!.deleted, isFalse);
      expect(set.createdAt, 5000000);
    },
  );

  test('photos et pièces jointes gardent leur ordre', () async {
    final setId = await db.createSet(
      const SetsCompanion(setNumber: Value('1-1'), name: Value('A')),
    );
    final copyId = await db.createCopy(setId, const CopiesCompanion());
    final a = await db.addPhoto(copyId, 'photos/a.jpg');
    final b = await db.addPhoto(copyId, 'photos/b.jpg');
    final c = await db.addPhoto(copyId, 'photos/c.jpg');
    var list = await db.watchPhotos(copyId).first;
    expect(list.map((p) => p.id), [a, b, c]);
    await db.reorderPhotos([c, a, b]);
    list = await db.watchPhotos(copyId).first;
    expect(list.map((p) => p.id), [c, a, b]);
    await db.deletePhoto(a);
    list = await db.watchPhotos(copyId).first;
    expect(list.map((p) => p.id), [c, b]);
  });

  test('inventaire regroupé et pièces manquantes', () async {
    final setId = await db.createSet(
      const SetsCompanion(setNumber: Value('1-1'), name: Value('A')),
    );
    final copyId = await db.createCopy(setId, const CopiesCompanion());
    await db.replaceInventory(setId, const [
      InventoryPart(
        partNum: '3001',
        partName: 'Brick 2 x 4',
        colorId: 4,
        colorName: 'Red',
        quantity: 2,
        blPartId: '3001',
        blColorId: 5,
      ),
      InventoryPart(
        partNum: '3001',
        partName: 'Brick 2 x 4',
        colorId: 4,
        colorName: 'Red',
        quantity: 3,
      ),
      InventoryPart(
        partNum: '3003',
        partName: 'Brick 2 x 2',
        colorId: 1,
        colorName: 'Blue',
        quantity: 1,
        isSpare: true,
      ),
    ]);
    final parts = await db.setPartsOf(setId);
    expect(parts.length, 2);
    expect(parts.first.quantity, 5);
    expect(parts.first.blColorId, 5);
    expect(parts.last.isSpare, isTrue);
    expect((await db.getSet(setId))!.inventoryLoaded, isTrue);

    await db.setMissing(copyId, parts.first, 2);
    var totals = await db.watchMissingTotals().first;
    expect(totals[copyId], 2);
    await db.setMissing(copyId, parts.first, 0);
    totals = await db.watchMissingTotals().first;
    expect(totals[copyId], isNull);
    // Même identifiant sur tous les appareils.
    final row = await db.select(db.missingParts).getSingle();
    expect(row.id, Ids.missingPart(copyId, '3001', 4, false));

    // Un nouvel inventaire sans la pièce 3003 la marque supprimée.
    await db.replaceInventory(setId, const [
      InventoryPart(
        partNum: '3001',
        partName: 'Brick 2 x 4',
        colorId: 4,
        colorName: 'Red',
        quantity: 5,
      ),
    ]);
    expect((await db.setPartsOf(setId)).length, 1);
  });

  test(
    'marques : ajout, renommage reporté sur les sets, suppression',
    () async {
      expect(await db.addBrand('Cada'), isTrue);
      expect(await db.addBrand('cada'), isFalse);
      final setId = await db.createSet(
        const SetsCompanion(
          brand: Value('Cobi'),
          setNumber: Value('2400'),
          name: Value('Tank'),
        ),
      );
      final cobi = (await db.allBrands()).firstWhere((b) => b.name == 'Cobi');
      await db.renameBrand(cobi.id, 'COBI');
      expect((await db.getSet(setId))!.brand, 'COBI');
      await db.deleteBrand(cobi.id);
      expect((await db.allBrands()).any((b) => b.name == 'COBI'), isFalse);
    },
  );

  test('codes-barres mémorisés', () async {
    expect(await db.lookupBarcode('5702015869935'), isNull);
    await db.rememberBarcode('5702015869935', '75192-1');
    expect(await db.lookupBarcode('5702015869935'), '75192-1');
  });
}
