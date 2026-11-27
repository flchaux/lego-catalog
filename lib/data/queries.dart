import 'package:drift/drift.dart';

import 'clock.dart';
import 'database.dart';
import 'ids.dart';

/// Une pièce de l'inventaire officiel d'un set, telle que fournie par
/// Rebrickable, avant enregistrement.
class InventoryPart {
  const InventoryPart({
    required this.partNum,
    required this.partName,
    required this.colorId,
    required this.colorName,
    required this.quantity,
    this.colorRgb,
    this.isSpare = false,
    this.blPartId,
    this.blColorId,
    this.imageUrl,
    this.elementId,
  });

  final String partNum;
  final String partName;
  final int colorId;
  final String colorName;
  final String? colorRgb;
  final int quantity;
  final bool isSpare;
  final String? blPartId;
  final int? blColorId;
  final String? imageUrl;
  final String? elementId;
}

/// Requêtes de la collection.
extension CollectionQueries on AppDatabase {
  // ============================================================== lecture

  Stream<List<SetEntry>> watchAllSets() =>
      (select(sets)..where((t) => t.deleted.equals(false))).watch();

  Stream<List<CopyEntry>> watchAllCopies() =>
      (select(copies)..where((t) => t.deleted.equals(false))).watch();

  Future<List<SetEntry>> allSets() =>
      (select(sets)..where((t) => t.deleted.equals(false))).get();

  Future<List<CopyEntry>> allCopies() =>
      (select(copies)..where((t) => t.deleted.equals(false))).get();

  Stream<SetEntry?> watchSet(String id) =>
      (select(sets)..where((t) => t.id.equals(id) & t.deleted.equals(false)))
          .watchSingleOrNull();

  Future<SetEntry?> getSet(String id) => (select(
    sets,
  )..where((t) => t.id.equals(id) & t.deleted.equals(false))).getSingleOrNull();

  /// Fiche non supprimée portant ce numéro (insensible à la casse).
  Future<SetEntry?> findSetByNumber(String setNumber) async {
    final rows =
        await (select(sets)..where(
              (t) =>
                  t.deleted.equals(false) &
                  t.setNumber.lower().equals(setNumber.trim().toLowerCase()),
            ))
            .get();
    return rows.isEmpty ? null : rows.first;
  }

  Stream<List<CopyEntry>> watchCopiesOfSet(String setId) =>
      (select(copies)
            ..where((t) => t.setId.equals(setId) & t.deleted.equals(false))
            ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
          .watch();

  Future<List<CopyEntry>> copiesOfSet(String setId) =>
      (select(copies)
            ..where((t) => t.setId.equals(setId) & t.deleted.equals(false))
            ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
          .get();

  Stream<CopyEntry?> watchCopy(String id) =>
      (select(copies)..where((t) => t.id.equals(id) & t.deleted.equals(false)))
          .watchSingleOrNull();

  Future<CopyEntry?> getCopy(String id) => (select(
    copies,
  )..where((t) => t.id.equals(id) & t.deleted.equals(false))).getSingleOrNull();

  Stream<List<PhotoEntry>> watchPhotos(String copyId) =>
      (select(photos)
            ..where((t) => t.copyId.equals(copyId) & t.deleted.equals(false))
            ..orderBy([
              (t) => OrderingTerm.asc(t.sortOrder),
              (t) => OrderingTerm.asc(t.createdAt),
            ]))
          .watch();

  /// Première photo de chaque exemplaire (pour les vignettes).
  Stream<List<PhotoEntry>> watchAllPhotos() =>
      (select(photos)
            ..where((t) => t.deleted.equals(false))
            ..orderBy([
              (t) => OrderingTerm.asc(t.sortOrder),
              (t) => OrderingTerm.asc(t.createdAt),
            ]))
          .watch();

  Stream<List<AttachmentEntry>> watchSetAttachments(String setId) =>
      (select(attachments)
            ..where((t) => t.setId.equals(setId) & t.deleted.equals(false))
            ..orderBy([
              (t) => OrderingTerm.asc(t.sortOrder),
              (t) => OrderingTerm.asc(t.createdAt),
            ]))
          .watch();

  Stream<List<AttachmentEntry>> watchCopyAttachments(String copyId) =>
      (select(attachments)
            ..where((t) => t.copyId.equals(copyId) & t.deleted.equals(false))
            ..orderBy([
              (t) => OrderingTerm.asc(t.sortOrder),
              (t) => OrderingTerm.asc(t.createdAt),
            ]))
          .watch();

  Stream<List<SetPartEntry>> watchSetParts(String setId) =>
      (select(setParts)
            ..where((t) => t.setId.equals(setId) & t.deleted.equals(false))
            ..orderBy([
              (t) => OrderingTerm.asc(t.isSpare),
              (t) => OrderingTerm.asc(t.sortOrder),
            ]))
          .watch();

  Future<List<SetPartEntry>> setPartsOf(String setId) =>
      (select(setParts)
            ..where((t) => t.setId.equals(setId) & t.deleted.equals(false))
            ..orderBy([
              (t) => OrderingTerm.asc(t.isSpare),
              (t) => OrderingTerm.asc(t.sortOrder),
            ]))
          .get();

  Stream<List<MissingPartEntry>> watchMissingParts(String copyId) =>
      (select(missingParts)..where(
            (t) =>
                t.copyId.equals(copyId) &
                t.deleted.equals(false) &
                t.quantity.isBiggerThanValue(0),
          ))
          .watch();

  Future<List<MissingPartEntry>> missingPartsOf(String copyId) =>
      (select(missingParts)..where(
            (t) =>
                t.copyId.equals(copyId) &
                t.deleted.equals(false) &
                t.quantity.isBiggerThanValue(0),
          ))
          .get();

  /// Nombre total de pièces manquantes par exemplaire.
  Stream<Map<String, int>> watchMissingTotals() {
    final total = missingParts.quantity.sum();
    final query = selectOnly(missingParts)
      ..addColumns([missingParts.copyId, total])
      ..where(missingParts.deleted.equals(false))
      ..groupBy([missingParts.copyId]);
    return query.watch().map(
      (rows) => {
        for (final r in rows) r.read(missingParts.copyId)!: r.read(total) ?? 0,
      }..removeWhere((_, v) => v <= 0),
    );
  }

  Stream<List<BrandEntry>> watchBrands() =>
      (select(brands)
            ..where((t) => t.deleted.equals(false))
            ..orderBy([
              (t) => OrderingTerm.asc(t.sortOrder),
              (t) => OrderingTerm.asc(t.name),
            ]))
          .watch();

  Future<List<BrandEntry>> allBrands() =>
      (select(brands)
            ..where((t) => t.deleted.equals(false))
            ..orderBy([
              (t) => OrderingTerm.asc(t.sortOrder),
              (t) => OrderingTerm.asc(t.name),
            ]))
          .get();

  // ============================================================ sets

  /// Crée une fiche de set. Pour un set du catalogue, l'identifiant est
  /// calculé à partir du numéro : si la fiche a existé puis été supprimée,
  /// elle est restaurée avec les nouvelles données.
  Future<String> createSet(SetsCompanion data, {String? id}) async {
    final setId = id ?? Ids.random();
    final now = Clock.now();
    return transaction(() async {
      final existing = await (select(
        sets,
      )..where((t) => t.id.equals(setId))).getSingleOrNull();
      if (existing == null) {
        await into(sets).insert(
          data.copyWith(
            id: Value(setId),
            createdAt: Value(now),
            updatedAt: Value(now),
            deleted: const Value(false),
          ),
        );
      } else {
        await (update(sets)..where((t) => t.id.equals(setId))).write(
          data.copyWith(
            id: Value(setId),
            createdAt: existing.deleted
                ? Value(now)
                : Value(existing.createdAt),
            updatedAt: Value(Clock.touch(existing.updatedAt)),
            deleted: const Value(false),
          ),
        );
      }
      return setId;
    });
  }

  Future<void> updateSet(String id, SetsCompanion changes) async {
    await transaction(() async {
      final existing = await (select(
        sets,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (existing == null) return;
      await (update(sets)..where((t) => t.id.equals(id))).write(
        changes.copyWith(updatedAt: Value(Clock.touch(existing.updatedAt))),
      );
    });
  }

  /// Supprime une fiche et tout ce qui en dépend (exemplaires, photos,
  /// pièces jointes, inventaire, pièces manquantes).
  Future<void> deleteSet(String id) async {
    await transaction(() async {
      final copyIds = (await (select(
        copies,
      )..where((t) => t.setId.equals(id))).get()).map((c) => c.id).toList();
      for (final copyId in copyIds) {
        await _softDeleteCopyChildren(copyId);
      }
      await _softDelete(copies, 'set_id = ?', [id]);
      await _softDelete(attachments, 'set_id = ?', [id]);
      await _softDelete(setParts, 'set_id = ?', [id]);
      await _softDelete(sets, 'id = ?', [id]);
    });
  }

  // ========================================================= exemplaires

  Future<String> createCopy(String setId, CopiesCompanion data) async {
    final id = Ids.random();
    final now = Clock.now();
    await into(copies).insert(
      data.copyWith(
        id: Value(id),
        setId: Value(setId),
        createdAt: Value(now),
        updatedAt: Value(now),
        deleted: const Value(false),
      ),
    );
    return id;
  }

  Future<void> updateCopy(String id, CopiesCompanion changes) async {
    await transaction(() async {
      final existing = await (select(
        copies,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (existing == null) return;
      await (update(copies)..where((t) => t.id.equals(id))).write(
        changes.copyWith(updatedAt: Value(Clock.touch(existing.updatedAt))),
      );
    });
  }

  Future<void> deleteCopy(String id) async {
    await transaction(() async {
      await _softDeleteCopyChildren(id);
      await _softDelete(copies, 'id = ?', [id]);
    });
  }

  Future<void> _softDeleteCopyChildren(String copyId) async {
    await _softDelete(photos, 'copy_id = ?', [copyId]);
    await _softDelete(attachments, 'copy_id = ?', [copyId]);
    await _softDelete(missingParts, 'copy_id = ?', [copyId]);
  }

  /// Marque des lignes comme supprimées, sans jamais les effacer.
  Future<void> _softDelete(
    TableInfo<Table, Object?> table,
    String where,
    List<Object> args,
  ) {
    return customUpdate(
      'UPDATE ${table.actualTableName} SET deleted = 1, '
      'updated_at = MAX(?, updated_at + 1) WHERE deleted = 0 AND $where',
      variables: [
        Variable.withInt(Clock.now()),
        for (final a in args) Variable(a),
      ],
      updates: {table},
      updateKind: UpdateKind.update,
    );
  }

  // ============================================================== photos

  Future<String> addPhoto(String copyId, String relativePath) async {
    final id = Ids.random();
    final now = Clock.now();
    final maxOrder = await _maxOrder(photos, 'copy_id = ?', copyId);
    await into(photos).insert(
      PhotosCompanion.insert(
        id: id,
        updatedAt: now,
        createdAt: now,
        copyId: copyId,
        filePath: relativePath,
        sortOrder: Value(maxOrder + 1),
      ),
    );
    return id;
  }

  Future<void> deletePhoto(String id) => _softDelete(photos, 'id = ?', [id]);

  /// Enregistre un nouvel ordre (liste d'identifiants dans l'ordre voulu).
  Future<void> reorderPhotos(List<String> orderedIds) =>
      _reorder(photos, orderedIds);

  // ===================================================== pièces jointes

  Future<String> addAttachment({
    String? setId,
    String? copyId,
    required String kind,
    required String label,
    String? url,
    String? filePath,
    int? fileSize,
  }) async {
    assert(setId != null || copyId != null);
    final id = Ids.random();
    final now = Clock.now();
    final maxOrder = setId != null
        ? await _maxOrder(attachments, 'set_id = ?', setId)
        : await _maxOrder(attachments, 'copy_id = ?', copyId!);
    await into(attachments).insert(
      AttachmentsCompanion.insert(
        id: id,
        updatedAt: now,
        createdAt: now,
        setId: Value(setId),
        copyId: Value(copyId),
        kind: kind,
        label: Value(label),
        url: Value(url),
        filePath: Value(filePath),
        fileSize: Value(fileSize),
        sortOrder: Value(maxOrder + 1),
      ),
    );
    return id;
  }

  Future<void> updateAttachment(String id, AttachmentsCompanion changes) async {
    await transaction(() async {
      final existing = await (select(
        attachments,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (existing == null) return;
      await (update(attachments)..where((t) => t.id.equals(id))).write(
        changes.copyWith(updatedAt: Value(Clock.touch(existing.updatedAt))),
      );
    });
  }

  Future<void> deleteAttachment(String id) =>
      _softDelete(attachments, 'id = ?', [id]);

  Future<void> reorderAttachments(List<String> orderedIds) =>
      _reorder(attachments, orderedIds);

  Future<int> _maxOrder(
    TableInfo<Table, Object?> table,
    String where,
    String arg,
  ) async {
    final row = await customSelect(
      'SELECT MAX(sort_order) AS m FROM ${table.actualTableName} '
      'WHERE deleted = 0 AND $where',
      variables: [Variable.withString(arg)],
      readsFrom: {table},
    ).getSingle();
    return row.read<int?>('m') ?? -1;
  }

  Future<void> _reorder(
    TableInfo<Table, Object?> table,
    List<String> orderedIds,
  ) async {
    await transaction(() async {
      for (var i = 0; i < orderedIds.length; i++) {
        await customUpdate(
          'UPDATE ${table.actualTableName} SET sort_order = ?, '
          'updated_at = MAX(?, updated_at + 1) WHERE id = ? AND sort_order <> ?',
          variables: [
            Variable.withInt(i),
            Variable.withInt(Clock.now()),
            Variable.withString(orderedIds[i]),
            Variable.withInt(i),
          ],
          updates: {table},
          updateKind: UpdateKind.update,
        );
      }
    });
  }

  // ========================================================== inventaire

  /// Enregistre l'inventaire officiel d'un set. Les pièces identiques
  /// (même référence, couleur et statut de rechange) sont regroupées.
  Future<void> replaceInventory(String setId, List<InventoryPart> parts) async {
    final merged = <String, InventoryPart>{};
    final order = <String>[];
    for (final p in parts) {
      final key = Ids.setPart(setId, p.partNum, p.colorId, p.isSpare);
      final prev = merged[key];
      if (prev == null) {
        merged[key] = p;
        order.add(key);
      } else {
        merged[key] = InventoryPart(
          partNum: prev.partNum,
          partName: prev.partName,
          colorId: prev.colorId,
          colorName: prev.colorName,
          colorRgb: prev.colorRgb,
          quantity: prev.quantity + p.quantity,
          isSpare: prev.isSpare,
          blPartId: prev.blPartId ?? p.blPartId,
          blColorId: prev.blColorId ?? p.blColorId,
          imageUrl: prev.imageUrl ?? p.imageUrl,
          elementId: prev.elementId ?? p.elementId,
        );
      }
    }

    await transaction(() async {
      final existing = {
        for (final row in await (select(
          setParts,
        )..where((t) => t.setId.equals(setId))).get())
          row.id: row,
      };
      for (var i = 0; i < order.length; i++) {
        final id = order[i];
        final p = merged[id]!;
        await into(setParts).insertOnConflictUpdate(
          SetPartsCompanion.insert(
            id: id,
            updatedAt: Clock.touch(existing[id]?.updatedAt),
            deleted: const Value(false),
            setId: setId,
            partNum: p.partNum,
            partName: Value(p.partName),
            colorId: p.colorId,
            colorName: Value(p.colorName),
            colorRgb: Value(p.colorRgb),
            quantity: p.quantity,
            isSpare: Value(p.isSpare),
            blPartId: Value(p.blPartId),
            blColorId: Value(p.blColorId),
            imageUrl: Value(p.imageUrl),
            elementId: Value(p.elementId),
            sortOrder: Value(i),
          ),
        );
      }
      for (final old in existing.values) {
        if (!merged.containsKey(old.id) && !old.deleted) {
          await _softDelete(setParts, 'id = ?', [old.id]);
        }
      }
      await updateSet(setId, const SetsCompanion(inventoryLoaded: Value(true)));
    });
  }

  /// Fixe la quantité manquante d'une pièce pour un exemplaire.
  Future<void> setMissing(
    String copyId,
    SetPartEntry part,
    int quantity,
  ) async {
    final id = Ids.missingPart(
      copyId,
      part.partNum,
      part.colorId,
      part.isSpare,
    );
    await transaction(() async {
      final existing = await (select(
        missingParts,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (existing == null && quantity <= 0) return;
      await into(missingParts).insertOnConflictUpdate(
        MissingPartsCompanion.insert(
          id: id,
          updatedAt: Clock.touch(existing?.updatedAt),
          deleted: Value(quantity <= 0),
          copyId: copyId,
          partNum: part.partNum,
          colorId: part.colorId,
          isSpare: Value(part.isSpare),
          quantity: quantity < 0 ? 0 : quantity,
        ),
      );
    });
  }

  /// Remet à zéro toutes les pièces manquantes d'un exemplaire.
  Future<void> clearMissing(String copyId) =>
      _softDelete(missingParts, 'copy_id = ?', [copyId]);

  // ============================================================ marques

  /// Ajoute une marque. Renvoie faux si elle existe déjà.
  Future<bool> addBrand(String name) async {
    final clean = name.trim();
    if (clean.isEmpty) return false;
    return transaction(() async {
      final current = await allBrands();
      if (current.any((b) => b.name.toLowerCase() == clean.toLowerCase())) {
        return false;
      }
      var id = Ids.brand(clean);
      final sameId = await (select(
        brands,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      // Identifiant déjà pris par une marque renommée : identifiant aléatoire.
      if (sameId != null &&
          sameId.name.toLowerCase() != clean.toLowerCase() &&
          !sameId.deleted) {
        id = Ids.random();
      }
      final maxOrder = current.isEmpty
          ? -1
          : current.map((b) => b.sortOrder).reduce((a, b) => a > b ? a : b);
      await into(brands).insertOnConflictUpdate(
        BrandsCompanion.insert(
          id: id,
          name: clean,
          updatedAt: Clock.touch(sameId?.updatedAt),
          deleted: const Value(false),
          sortOrder: Value(maxOrder + 1),
        ),
      );
      return true;
    });
  }

  /// Renomme une marque et met à jour les sets qui la portent.
  Future<void> renameBrand(String id, String newName) async {
    final clean = newName.trim();
    if (clean.isEmpty) return;
    await transaction(() async {
      final brand = await (select(
        brands,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (brand == null || brand.name == clean) return;
      await (update(brands)..where((t) => t.id.equals(id))).write(
        BrandsCompanion(
          name: Value(clean),
          updatedAt: Value(Clock.touch(brand.updatedAt)),
        ),
      );
      await customUpdate(
        'UPDATE sets SET brand = ?, updated_at = MAX(?, updated_at + 1) '
        'WHERE brand = ? AND deleted = 0',
        variables: [
          Variable.withString(clean),
          Variable.withInt(Clock.now()),
          Variable.withString(brand.name),
        ],
        updates: {sets},
        updateKind: UpdateKind.update,
      );
    });
  }

  Future<void> deleteBrand(String id) => _softDelete(brands, 'id = ?', [id]);

  Future<void> reorderBrands(List<String> orderedIds) =>
      _reorder(brands, orderedIds);

  // ======================================================= codes-barres

  /// Numéro de set mémorisé pour ce code-barres.
  Future<String?> lookupBarcode(String code) async {
    final row =
        await (select(barcodes)..where(
              (t) => t.id.equals(Ids.barcode(code)) & t.deleted.equals(false),
            ))
            .getSingleOrNull();
    return row?.setNumber;
  }

  /// Mémorise l'association entre un code-barres et un numéro de set.
  Future<void> rememberBarcode(String code, String setNumber) async {
    final id = Ids.barcode(code);
    final existing = await (select(
      barcodes,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    if (existing != null &&
        !existing.deleted &&
        existing.setNumber == setNumber) {
      return;
    }
    await into(barcodes).insertOnConflictUpdate(
      BarcodesCompanion.insert(
        id: id,
        updatedAt: Clock.touch(existing?.updatedAt),
        deleted: const Value(false),
        code: code.trim(),
        setNumber: setNumber,
      ),
    );
  }
}
