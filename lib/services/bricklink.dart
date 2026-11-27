import '../data/database.dart';

/// Adresse de la page d'un set sur BrickLink.
///
/// BrickLink attend le numéro avec sa version (75192-1).
Uri bricklinkSetUrl(String setNumber) {
  var n = setNumber.trim();
  if (n.isNotEmpty && !n.contains('-')) n = '$n-1';
  return Uri.parse(
    'https://www.bricklink.com/v2/catalog/catalogitem.page?S=${Uri.encodeQueryComponent(n)}',
  );
}

/// Adresse de la page d'un set sur Rebrickable.
Uri rebrickableSetUrl(String setNumber) => Uri.parse(
  'https://rebrickable.com/sets/${Uri.encodeComponent(setNumber.trim())}/',
);

/// Pièce manquante sans correspondance BrickLink.
class UnmappedPart {
  const UnmappedPart(this.part, this.quantity);

  final SetPartEntry part;
  final int quantity;
}

/// Résultat de la préparation d'une Wanted List.
class WantedList {
  const WantedList(this.xml, this.itemCount, this.unmapped);

  /// Contenu du fichier XML.
  final String xml;

  /// Nombre de lignes (pièce + couleur) exportées.
  final int itemCount;

  /// Pièces manquantes sans référence BrickLink, listées à part.
  final List<UnmappedPart> unmapped;
}

/// Prépare la Wanted List BrickLink (XML) des pièces manquantes.
///
/// Format : INVENTORY > ITEM > ITEMTYPE (P), ITEMID, COLOR, MINQTY. Les pièces
/// identiques côté BrickLink sont regroupées.
WantedList buildWantedList(
  List<SetPartEntry> parts,
  List<MissingPartEntry> missing,
) {
  String key(String partNum, int colorId, bool spare) =>
      '$partNum|$colorId|${spare ? 1 : 0}';
  final partsByKey = {
    for (final p in parts) key(p.partNum, p.colorId, p.isSpare): p,
  };

  final items = <String, (String itemId, int color, int qty)>{};
  final order = <String>[];
  final unmapped = <UnmappedPart>[];
  for (final m in missing) {
    if (m.deleted || m.quantity <= 0) continue;
    final part = partsByKey[key(m.partNum, m.colorId, m.isSpare)];
    if (part == null) continue;
    final itemId = part.blPartId;
    final color = part.blColorId;
    if (itemId == null || itemId.isEmpty || color == null) {
      unmapped.add(UnmappedPart(part, m.quantity));
      continue;
    }
    final k = '$itemId|$color';
    final prev = items[k];
    if (prev == null) {
      items[k] = (itemId, color, m.quantity);
      order.add(k);
    } else {
      items[k] = (itemId, color, prev.$3 + m.quantity);
    }
  }

  final b = StringBuffer('<INVENTORY>\n');
  for (final k in order) {
    final (itemId, color, qty) = items[k]!;
    b
      ..write('  <ITEM>\n')
      ..write('    <ITEMTYPE>P</ITEMTYPE>\n')
      ..write('    <ITEMID>${xmlEscape(itemId)}</ITEMID>\n')
      ..write('    <COLOR>$color</COLOR>\n')
      ..write('    <MINQTY>$qty</MINQTY>\n')
      ..write('  </ITEM>\n');
  }
  b.write('</INVENTORY>\n');
  return WantedList(b.toString(), order.length, unmapped);
}

String xmlEscape(String s) => s
    .replaceAll('&', '&amp;')
    .replaceAll('<', '&lt;')
    .replaceAll('>', '&gt;')
    .replaceAll('"', '&quot;')
    .replaceAll("'", '&apos;');
