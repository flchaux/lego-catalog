import 'package:uuid/uuid.dart';

/// Fabrique des identifiants (UUID texte).
///
/// Les lignes qui peuvent être créées séparément sur le PC et sur le téléphone
/// pour la même chose (un set du catalogue, une marque, une pièce d'inventaire,
/// une pièce manquante, un code-barres) reçoivent un UUID calculé à partir de
/// leur contenu (UUID version 5). Les deux appareils produisent alors le même
/// identifiant, et la fusion ne crée pas de doublon.
class Ids {
  Ids._();

  static const _uuid = Uuid();

  /// Espace de noms propre à l'application (UUID fixe, ne jamais modifier).
  static const _namespace = '9b2f6c1e-4d7a-5e83-a1f0-3c5d8e7b2a46';

  static String _v5(String name) => _uuid.v5(_namespace, name);

  /// Nouvel identifiant aléatoire.
  static String random() => _uuid.v4();

  /// Fiche d'un set issu du catalogue Rebrickable (ex. 75192-1).
  static String catalogSet(String setNumber) =>
      _v5('set:rebrickable:${setNumber.trim().toLowerCase()}');

  /// Marque (insensible à la casse).
  static String brand(String name) => _v5('brand:${name.trim().toLowerCase()}');

  /// Ligne d'inventaire officiel d'un set.
  static String setPart(
    String setId,
    String partNum,
    int colorId,
    bool isSpare,
  ) => _v5('set_part:$setId:$partNum:$colorId:${isSpare ? 1 : 0}');

  /// Pièce manquante d'un exemplaire.
  static String missingPart(
    String copyId,
    String partNum,
    int colorId,
    bool isSpare,
  ) => _v5('missing_part:$copyId:$partNum:$colorId:${isSpare ? 1 : 0}');

  /// Code-barres mémorisé.
  static String barcode(String code) => _v5('barcode:${code.trim()}');
}
