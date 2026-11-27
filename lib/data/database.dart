import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';

import 'clock.dart';
import 'ids.dart';
import 'tables.dart';

export 'tables.dart';

part 'database.g.dart';

/// Marques proposées à la première ouverture.
const List<String> defaultBrands = ['Lego', 'Cobi', 'Bluebrixx', 'Mega'];

/// Base de la collection (fichier collection.sqlite).
@DriftDatabase(
  tables: [
    Sets,
    Copies,
    Attachments,
    Photos,
    SetParts,
    MissingParts,
    Brands,
    Barcodes,
    Meta,
  ],
)
class AppDatabase extends _$AppDatabase {
  /// [initializeDevice] vaut faux pour une base importée d'un autre appareil :
  /// ni identifiant d'appareil ni marques par défaut ne lui sont ajoutés.
  AppDatabase(super.e, {this.initializeDevice = true});

  /// Ouvre la base d'un fichier, dans un isolat séparé.
  factory AppDatabase.open(File file, {bool initializeDevice = true}) =>
      AppDatabase(
        NativeDatabase.createInBackground(file),
        initializeDevice: initializeDevice,
      );

  /// Base en mémoire, pour les tests.
  factory AppDatabase.memory() => AppDatabase(NativeDatabase.memory());

  final bool initializeDevice;

  /// Version du schéma. Toute modification du schéma passe par une migration
  /// et l'incrémentation de ce numéro.
  static const int currentSchemaVersion = 1;

  /// Tables échangées entre appareils (toutes sauf meta).
  List<TableInfo<Table, Object?>> get syncedTables => [
    sets,
    copies,
    attachments,
    photos,
    setParts,
    missingParts,
    brands,
    barcodes,
  ];

  @override
  int get schemaVersion => currentSchemaVersion;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
    },
    onUpgrade: (m, from, to) async {
      // Les migrations des versions suivantes du schéma viendront ici, par
      // exemple : if (from < 2) { await m.addColumn(sets, sets.nouvelleColonne); }
    },
    beforeOpen: (details) async {
      final current = await getMeta('schema_version');
      if (current != '$currentSchemaVersion') {
        await setMeta('schema_version', '$currentSchemaVersion');
      }
      if (initializeDevice) {
        if (await getMeta('device_id') == null) {
          await setMeta('device_id', Ids.random());
        }
        await _seedBrands();
      }
    },
  );

  // ---------------------------------------------------------------- meta

  Future<String?> getMeta(String key) async {
    final row =
        await (select(meta)
              ..where((t) => t.id.equals(key) & t.deleted.equals(false)))
            .getSingleOrNull();
    return row?.value;
  }

  Future<void> setMeta(String key, String value) async {
    final existing = await (select(
      meta,
    )..where((t) => t.id.equals(key))).getSingleOrNull();
    await into(meta).insertOnConflictUpdate(
      MetaCompanion.insert(
        id: key,
        value: value,
        updatedAt: Clock.touch(existing?.updatedAt),
        deleted: const Value(false),
      ),
    );
  }

  /// Identifiant de cet appareil.
  Future<String> deviceId() async => await getMeta('device_id') ?? '';

  /// Version du schéma enregistrée dans la table meta.
  Future<int> storedSchemaVersion() async =>
      int.tryParse(await getMeta('schema_version') ?? '') ?? 0;

  // ------------------------------------------------------------- marques

  /// Ajoute les marques par défaut si elles n'ont jamais existé. Leur date de
  /// modification est nulle : toute modification faite ailleurs l'emporte.
  Future<void> _seedBrands() async {
    var order = 0;
    for (final name in defaultBrands) {
      final id = Ids.brand(name);
      final exists = await (select(
        brands,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (exists == null) {
        await into(brands).insert(
          BrandsCompanion.insert(
            id: id,
            name: name,
            updatedAt: 0,
            sortOrder: Value(order),
          ),
        );
      }
      order++;
    }
  }
}
