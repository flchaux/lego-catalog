import 'package:drift/drift.dart';

/// Colonnes communes à toutes les tables de la collection.
///
/// - `id` : UUID texte ;
/// - `updated_at` : horodatage UTC (millisecondes) de la dernière modification ;
/// - `deleted` : vrai quand la ligne est supprimée. Une ligne n'est jamais
///   effacée, pour que la fusion transmette la suppression à l'autre appareil.
mixin SyncColumns on Table {
  TextColumn get id => text()();
  IntColumn get updatedAt => integer()();
  BoolColumn get deleted => boolean().withDefault(const Constant(false))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Fiche d'un set (données catalogue, identiques pour tous).
@DataClassName('SetEntry')
class Sets extends Table with SyncColumns {
  /// Date d'ajout à la collection (millisecondes UTC).
  IntColumn get createdAt => integer()();
  TextColumn get brand => text().withDefault(const Constant('Lego'))();

  /// Numéro avec suffixe de version : 75192-1.
  TextColumn get setNumber => text().withDefault(const Constant(''))();
  TextColumn get name => text().withDefault(const Constant(''))();
  TextColumn get theme => text().nullable()();
  TextColumn get subtheme => text().nullable()();
  IntColumn get year => integer().nullable()();
  IntColumn get pieceCount => integer().nullable()();
  IntColumn get minifigCount => integer().nullable()();
  TextColumn get description => text().nullable()();

  /// Image officielle, chemin relatif (`images/<uuid>.jpg`).
  TextColumn get imagePath => text().nullable()();

  /// rebrickable ou manuel.
  TextColumn get source => text().withDefault(const Constant('manuel'))();

  /// Adresse de l'image officielle, tant qu'elle n'est pas téléchargée.
  TextColumn get imageUrl => text().nullable()();

  /// Inventaire des pièces téléchargé depuis Rebrickable.
  BoolColumn get inventoryLoaded =>
      boolean().withDefault(const Constant(false))();

  /// Description déjà cherchée sur Brickset.
  BoolColumn get bricksetChecked =>
      boolean().withDefault(const Constant(false))();
}

/// Exemplaire possédé (ou souhaité, ou vendu) d'un set.
@DataClassName('CopyEntry')
@TableIndex(name: 'idx_copies_set', columns: {#setId})
class Copies extends Table with SyncColumns {
  IntColumn get createdAt => integer()();
  TextColumn get setId => text()();

  /// possede, souhaite, vendu.
  TextColumn get status => text().withDefault(const Constant('possede'))();

  /// achat_neuf, achat_occasion, cadeau, autre.
  TextColumn get origin => text().nullable()();
  TextColumn get purchasePlace => text().nullable()();

  /// Date au format AAAA-MM-JJ.
  TextColumn get purchaseDate => text().nullable()();

  /// Montants en centimes d'euro (évite les erreurs d'arrondi).
  IntColumn get purchasePriceCents => integer().nullable()();
  IntColumn get estimatedValueCents => integer().nullable()();

  /// neuf_scelle, neuf_ouvert, monte, demonte_trie, demonte_vrac, incomplet.
  TextColumn get condition => text().nullable()();

  /// absente, abimee, bon_etat, scellee.
  TextColumn get boxState => text().nullable()();

  /// absente, abimee, bon_etat.
  TextColumn get instructionsState => text().nullable()();

  /// Autocollants posés (null : non renseigné).
  BoolColumn get stickersApplied => boolean().nullable()();
  TextColumn get extras => text().nullable()();
  TextColumn get storageLocation => text().nullable()();

  /// Chemin d'un dossier sur le PC (masqué sur Android).
  TextColumn get pcFolderPath => text().nullable()();
  TextColumn get notes => text().nullable()();
}

/// Liens et fichiers d'un set ou d'un exemplaire.
@DataClassName('AttachmentEntry')
@TableIndex(name: 'idx_attachments_set', columns: {#setId})
@TableIndex(name: 'idx_attachments_copy', columns: {#copyId})
class Attachments extends Table with SyncColumns {
  IntColumn get createdAt => integer()();
  TextColumn get setId => text().nullable()();
  TextColumn get copyId => text().nullable()();

  /// lien, pdf, video, document.
  TextColumn get kind => text().named('type')();
  TextColumn get label => text().withDefault(const Constant(''))();

  /// Adresse web (liens).
  TextColumn get url => text().nullable()();

  /// Chemin relatif du fichier (`files/<uuid>.pdf`).
  TextColumn get filePath => text().nullable()();
  IntColumn get fileSize => integer().nullable()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
}

/// Photos d'un exemplaire.
@DataClassName('PhotoEntry')
@TableIndex(name: 'idx_photos_copy', columns: {#copyId})
class Photos extends Table with SyncColumns {
  IntColumn get createdAt => integer()();
  TextColumn get copyId => text()();

  /// Chemin relatif (`photos/<uuid>.jpg`).
  TextColumn get filePath => text()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
}

/// Inventaire officiel d'un set importé de Rebrickable.
@DataClassName('SetPartEntry')
@TableIndex(name: 'idx_set_parts_set', columns: {#setId})
class SetParts extends Table with SyncColumns {
  TextColumn get setId => text()();
  TextColumn get partNum => text()();
  TextColumn get partName => text().withDefault(const Constant(''))();
  IntColumn get colorId => integer()();
  TextColumn get colorName => text().withDefault(const Constant(''))();

  /// Couleur au format hexadécimal (C91A09).
  TextColumn get colorRgb => text().nullable()();
  IntColumn get quantity => integer()();
  BoolColumn get isSpare => boolean().withDefault(const Constant(false))();

  /// Références BrickLink de la pièce et de la couleur.
  TextColumn get blPartId => text().nullable()();
  IntColumn get blColorId => integer().nullable()();
  TextColumn get imageUrl => text().nullable()();
  TextColumn get elementId => text().nullable()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
}

/// Pièces manquantes d'un exemplaire.
@DataClassName('MissingPartEntry')
@TableIndex(name: 'idx_missing_parts_copy', columns: {#copyId})
class MissingParts extends Table with SyncColumns {
  TextColumn get copyId => text()();
  TextColumn get partNum => text()();
  IntColumn get colorId => integer()();
  BoolColumn get isSpare => boolean().withDefault(const Constant(false))();
  IntColumn get quantity => integer()();
}

/// Liste des marques, modifiable.
@DataClassName('BrandEntry')
class Brands extends Table with SyncColumns {
  TextColumn get name => text()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
}

/// Codes-barres mémorisés : code EAN ou UPC de la boîte, numéro du set.
@DataClassName('BarcodeEntry')
class Barcodes extends Table with SyncColumns {
  TextColumn get code => text()();
  TextColumn get setNumber => text()();
}

/// Informations propres à l'appareil : version du schéma, identifiant.
/// Cette table n'est pas fusionnée lors d'un import.
@DataClassName('MetaEntry')
class Meta extends Table with SyncColumns {
  TextColumn get value => text()();
}
