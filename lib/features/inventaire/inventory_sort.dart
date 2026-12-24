import 'dart:math' as math;

import '../../app/collection_view.dart' show compareSetNumbers;
import '../../data/catalog_database.dart' show normalizeSearch;
import '../../data/database.dart';
import '../../data/enums.dart';

/// Tri de la liste des pièces d'un inventaire.
enum InventorySort implements Coded {
  couleur('couleur', 'Couleur'),
  nom('nom', 'Nom (alphabétique)'),
  reference('reference', 'Référence'),
  quantite('quantite', 'Quantité prévue'),
  manquantes('manquantes', 'Manquantes en premier');

  const InventorySort(this.code, this.label);
  @override
  final String code;
  @override
  final String label;

  /// Libellé court, pour le résumé en tête de liste.
  String get shortLabel => switch (this) {
    InventorySort.couleur => 'par couleur',
    InventorySort.nom => 'par nom',
    InventorySort.reference => 'par référence',
    InventorySort.quantite => 'par quantité',
    InventorySort.manquantes => 'manquantes en premier',
  };

  static InventorySort of(String? code) =>
      fromCode(values, code) ?? InventorySort.couleur;
}

/// Élément de la liste affichée : titre de groupe ou pièce.
sealed class InventoryItem {
  const InventoryItem();
}

/// Titre d'une section (pièces de rechange) ou d'un groupe de couleur.
class InventoryHeader extends InventoryItem {
  const InventoryHeader({
    required this.title,
    this.colorRgb,
    this.quantity,
    this.isSection = false,
  });

  final String title;

  /// Couleur du groupe (null pour une section).
  final String? colorRgb;

  /// Nombre de pièces prévues dans le groupe.
  final int? quantity;

  /// Vrai pour un titre de section (pièces de rechange).
  final bool isSection;
}

/// Une ligne de l'inventaire, avec la quantité manquante de l'exemplaire.
class InventoryPartItem extends InventoryItem {
  const InventoryPartItem(this.part, this.missing);

  final SetPartEntry part;
  final int missing;
}

/// Clé d'une pièce manquante : référence, couleur, rechange.
String partKey(String partNum, int colorId, bool isSpare) =>
    '$partNum|$colorId|${isSpare ? 1 : 0}';

/// Prépare la liste affichée : filtre (recherche, manquantes seules), tri,
/// pièces de rechange à la fin, titres de groupe en tri par couleur.
List<InventoryItem> buildInventoryList({
  required List<SetPartEntry> parts,
  required Map<String, int> missingByKey,
  required InventorySort sort,
  String query = '',
  bool onlyMissing = false,
}) {
  int missingOf(SetPartEntry p) =>
      missingByKey[partKey(p.partNum, p.colorId, p.isSpare)] ?? 0;

  final q = normalizeSearch(query);
  final visible = parts.where((p) {
    if (onlyMissing && missingOf(p) == 0) return false;
    if (q.isEmpty) return true;
    return normalizeSearch('${p.partNum} ${p.partName} ${p.colorName}')
        .contains(q);
  }).toList();

  final ranks = <int, ColorRank>{};
  ColorRank rankOf(SetPartEntry p) =>
      ranks.putIfAbsent(p.colorId, () => ColorRank.of(p.colorRgb, p.colorName));

  int byColor(SetPartEntry a, SetPartEntry b) {
    final r = rankOf(a).compareTo(rankOf(b));
    if (r != 0) return r;
    return a.colorId.compareTo(b.colorId);
  }

  int byName(SetPartEntry a, SetPartEntry b) =>
      normalizeSearch(a.partName).compareTo(normalizeSearch(b.partName));

  int byReference(SetPartEntry a, SetPartEntry b) =>
      compareSetNumbers(a.partNum, b.partNum);

  int compare(SetPartEntry a, SetPartEntry b) {
    final criteria = switch (sort) {
      InventorySort.couleur => [byColor, byName, byReference],
      InventorySort.nom => [byName, byColor, byReference],
      InventorySort.reference => [byReference, byColor],
      InventorySort.quantite => [
        (SetPartEntry x, SetPartEntry y) => y.quantity.compareTo(x.quantity),
        byColor,
        byName,
      ],
      InventorySort.manquantes => [
        (SetPartEntry x, SetPartEntry y) =>
            missingOf(y).compareTo(missingOf(x)),
        byColor,
        byName,
      ],
    };
    for (final c in criteria) {
      final r = c(a, b);
      if (r != 0) return r;
    }
    return a.sortOrder.compareTo(b.sortOrder);
  }

  final main = visible.where((p) => !p.isSpare).toList()..sort(compare);
  final spares = visible.where((p) => p.isSpare).toList()..sort(compare);

  final items = <InventoryItem>[];
  if (sort == InventorySort.couleur) {
    var i = 0;
    while (i < main.length) {
      var j = i;
      var quantity = 0;
      while (j < main.length && main[j].colorId == main[i].colorId) {
        quantity += main[j].quantity;
        j++;
      }
      items.add(
        InventoryHeader(
          title: main[i].colorName.isEmpty
              ? 'Couleur inconnue'
              : main[i].colorName,
          colorRgb: main[i].colorRgb,
          quantity: quantity,
        ),
      );
      for (var k = i; k < j; k++) {
        items.add(InventoryPartItem(main[k], missingOf(main[k])));
      }
      i = j;
    }
  } else {
    for (final p in main) {
      items.add(InventoryPartItem(p, missingOf(p)));
    }
  }
  if (spares.isNotEmpty) {
    items.add(
      const InventoryHeader(title: 'Pièces de rechange', isSection: true),
    );
    for (final p in spares) {
      items.add(InventoryPartItem(p, missingOf(p)));
    }
  }
  return items;
}

/// Rang visuel d'une couleur, pour ranger côte à côte les couleurs proches :
/// couleurs opaques puis transparentes ; dans chacune, les neutres du plus
/// foncé au plus clair (noir, gris, blanc), puis les couleurs vives dans
/// l'ordre de l'arc-en-ciel (rouge, orange, jaune, vert, bleu, violet, rose).
class ColorRank implements Comparable<ColorRank> {
  const ColorRank(this.transparent, this.group, this.hue, this.lightness);

  /// 1 pour une couleur transparente (nom en « Trans- »).
  final int transparent;

  /// 0 : neutre ; 1 : couleur vive ; 2 : couleur inconnue.
  final int group;

  /// Teinte en degrés (les rouges proches de 360° comptent comme négatifs).
  final double hue;

  /// Luminosité de 0 (noir) à 1 (blanc).
  final double lightness;

  factory ColorRank.of(String? rgb, String colorName) {
    final transparent = colorName.toLowerCase().startsWith('trans') ? 1 : 0;
    final value = int.tryParse((rgb ?? '').trim(), radix: 16);
    if (value == null || (rgb ?? '').trim().length != 6) {
      return ColorRank(transparent, 2, 0, 0);
    }
    final r = ((value >> 16) & 0xFF) / 255;
    final g = ((value >> 8) & 0xFF) / 255;
    final b = (value & 0xFF) / 255;
    final maxC = math.max(r, math.max(g, b));
    final minC = math.min(r, math.min(g, b));
    final chroma = maxC - minC;
    final lightness = (maxC + minC) / 2;
    // Gris, noirs (même légèrement teintés) et blancs.
    if (chroma < 0.1 || lightness < 0.08 || lightness > 0.95) {
      return ColorRank(transparent, 0, 0, lightness);
    }
    double hue;
    if (maxC == r) {
      hue = 60 * (((g - b) / chroma) % 6);
    } else if (maxC == g) {
      hue = 60 * (((b - r) / chroma) + 2);
    } else {
      hue = 60 * (((r - g) / chroma) + 4);
    }
    if (hue >= 345) hue -= 360;
    return ColorRank(transparent, 1, hue, lightness);
  }

  @override
  int compareTo(ColorRank other) {
    if (transparent != other.transparent) {
      return transparent.compareTo(other.transparent);
    }
    if (group != other.group) return group.compareTo(other.group);
    if (group == 1) {
      // Teintes regroupées par tranches de 10° pour que les nuances d'une
      // même couleur restent ensemble, de la plus foncée à la plus claire.
      final ha = (hue / 10).floor();
      final hb = (other.hue / 10).floor();
      if (ha != hb) return ha.compareTo(hb);
    }
    return lightness.compareTo(other.lightness);
  }
}
