/// Listes de valeurs de la base, avec leur code stocké et leur libellé affiché.
library;

/// Valeur d'une liste : un code stocké en base et un libellé en français.
abstract interface class Coded {
  String get code;
  String get label;
}

/// Retrouve la valeur correspondant à un code, ou null.
T? fromCode<T extends Coded>(List<T> values, String? code) {
  if (code == null) return null;
  for (final v in values) {
    if (v.code == code) return v;
  }
  return null;
}

/// Statut d'un exemplaire.
enum CopyStatus implements Coded {
  possede('possede', 'Possédé', 'Possédés'),
  souhaite('souhaite', 'Souhaité', 'Souhaités'),
  vendu('vendu', 'Vendu', 'Vendus');

  const CopyStatus(this.code, this.label, this.plural);
  @override
  final String code;
  @override
  final String label;
  final String plural;

  static CopyStatus of(String? code) =>
      fromCode(values, code) ?? CopyStatus.possede;
}

/// Origine (provenance) d'un exemplaire.
enum CopyOrigin implements Coded {
  achatNeuf('achat_neuf', 'Achat neuf'),
  achatOccasion('achat_occasion', "Achat d'occasion"),
  cadeau('cadeau', 'Cadeau'),
  autre('autre', 'Autre');

  const CopyOrigin(this.code, this.label);
  @override
  final String code;
  @override
  final String label;
}

/// État du set.
enum SetCondition implements Coded {
  neufScelle('neuf_scelle', 'Neuf scellé'),
  neufOuvert('neuf_ouvert', 'Neuf ouvert'),
  monte('monte', 'Monté'),
  demonteTrie('demonte_trie', 'Démonté trié'),
  demonteVrac('demonte_vrac', 'Démonté en vrac'),
  incomplet('incomplet', 'Incomplet');

  const SetCondition(this.code, this.label);
  @override
  final String code;
  @override
  final String label;
}

/// État de la boîte.
enum BoxState implements Coded {
  absente('absente', 'Absente'),
  abimee('abimee', 'Abîmée'),
  bonEtat('bon_etat', 'Bon état'),
  scellee('scellee', 'Scellée');

  const BoxState(this.code, this.label);
  @override
  final String code;
  @override
  final String label;
}

/// État de la notice papier.
enum InstructionsState implements Coded {
  absente('absente', 'Absente'),
  abimee('abimee', 'Abîmée'),
  bonEtat('bon_etat', 'Bon état');

  const InstructionsState(this.code, this.label);
  @override
  final String code;
  @override
  final String label;
}

/// Origine de la fiche d'un set.
enum SetSource implements Coded {
  rebrickable('rebrickable', 'Catalogue Rebrickable'),
  manuel('manuel', 'Saisie manuelle');

  const SetSource(this.code, this.label);
  @override
  final String code;
  @override
  final String label;

  static SetSource of(String? code) =>
      fromCode(values, code) ?? SetSource.manuel;
}

/// Type de pièce jointe.
enum AttachmentKind implements Coded {
  lien('lien', 'Lien'),
  pdf('pdf', 'PDF'),
  video('video', 'Vidéo'),
  document('document', 'Document');

  const AttachmentKind(this.code, this.label);
  @override
  final String code;
  @override
  final String label;

  static AttachmentKind of(String? code) =>
      fromCode(values, code) ?? AttachmentKind.lien;
}
