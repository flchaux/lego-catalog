import 'package:drift/drift.dart';

import '../data/catalog_database.dart';
import '../data/database.dart';
import '../data/enums.dart';
import '../data/ids.dart';
import '../data/queries.dart';

/// Ajout de sets à la collection.
class CollectionActions {
  CollectionActions(this.db);

  final AppDatabase db;

  /// Fiche déjà présente pour ce numéro du catalogue, ou null.
  Future<SetEntry?> existingCatalogSet(String setNum) async =>
      await db.getSet(Ids.catalogSet(setNum)) ??
      await db.findSetByNumber(setNum);

  /// Ajoute un set du catalogue (fiche, si elle n'existe pas encore, puis un
  /// premier exemplaire). Renvoie l'identifiant de la fiche et de l'exemplaire.
  Future<({String setId, String copyId})> addFromCatalog(
    CatalogHit hit, {
    required CopyStatus status,
  }) async {
    var setId = Ids.catalogSet(hit.setNum);
    final existing = await existingCatalogSet(hit.setNum);
    if (existing != null) {
      setId = existing.id;
    } else {
      await db.createSet(
        SetsCompanion(
          brand: const Value('Lego'),
          setNumber: Value(hit.setNum),
          name: Value(hit.name),
          theme: Value(hit.theme),
          subtheme: Value(hit.subtheme),
          year: Value(hit.year),
          pieceCount: Value(hit.numParts),
          minifigCount: Value(hit.minifigCount),
          source: Value(SetSource.rebrickable.code),
          imageUrl: Value(hit.imgUrl),
          inventoryLoaded: const Value(false),
          bricksetChecked: const Value(false),
        ),
        id: setId,
      );
    }
    final copyId = await db.createCopy(
      setId,
      CopiesCompanion(status: Value(status.code)),
    );
    return (setId: setId, copyId: copyId);
  }

  /// Ajoute un exemplaire à une fiche existante.
  Future<String> addCopy(
    String setId, {
    CopyStatus status = CopyStatus.possede,
  }) => db.createCopy(setId, CopiesCompanion(status: Value(status.code)));
}
