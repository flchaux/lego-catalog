import 'dart:convert';
import 'dart:typed_data';

import '../app/format.dart';
import '../data/database.dart';
import '../data/enums.dart';
import 'rebrickable/csv.dart';

/// Export de la collection en CSV lisible par Excel (séparateur point-virgule,
/// UTF-8 avec BOM, montants avec virgule décimale). Une ligne par exemplaire ;
/// un set sans exemplaire donne une ligne avec les seules colonnes du set.
Uint8List buildCollectionCsv(
  List<SetEntry> sets,
  Map<String, List<CopyEntry>> copiesBySet, {
  Map<String, int> missingByCopy = const {},
  bool includePcFolder = true,
}) {
  final headers = [
    'Marque',
    'Numéro',
    'Nom',
    'Thème',
    'Sous-thème',
    'Année',
    'Pièces',
    'Minifigs',
    'Statut',
    'Origine',
    "Lieu d'achat",
    "Date d'achat",
    "Prix d'achat (€)",
    'Valeur estimée (€)',
    'État',
    'Boîte',
    'Notice',
    'Autocollants',
    'Éléments supplémentaires',
    'Rangement',
    'Pièces manquantes',
    if (includePcFolder) 'Dossier sur le PC',
    'Notes',
  ];
  final lines = <String>[headers.map(csvEscape).join(';')];
  for (final s in sets) {
    final setCells = [
      s.brand,
      s.setNumber,
      s.name,
      s.theme ?? '',
      s.subtheme ?? '',
      s.year?.toString() ?? '',
      s.pieceCount?.toString() ?? '',
      s.minifigCount?.toString() ?? '',
    ];
    final copies = copiesBySet[s.id] ?? const <CopyEntry>[];
    if (copies.isEmpty) {
      lines.add(
        [
          ...setCells,
          ...List.filled(headers.length - setCells.length, ''),
        ].map(csvEscape).join(';'),
      );
      continue;
    }
    for (final c in copies) {
      final stickers = switch (c.stickersApplied) {
        true => 'Posés',
        false => 'Non posés',
        null => '',
      };
      final missing = missingByCopy[c.id] ?? 0;
      lines.add(
        [
          ...setCells,
          CopyStatus.of(c.status).label,
          fromCode(CopyOrigin.values, c.origin)?.label ?? '',
          c.purchasePlace ?? '',
          formatIsoDate(c.purchaseDate),
          formatEurosPlain(c.purchasePriceCents),
          formatEurosPlain(c.estimatedValueCents),
          fromCode(SetCondition.values, c.condition)?.label ?? '',
          fromCode(BoxState.values, c.boxState)?.label ?? '',
          fromCode(InstructionsState.values, c.instructionsState)?.label ?? '',
          stickers,
          c.extras ?? '',
          c.storageLocation ?? '',
          missing > 0 ? '$missing' : '',
          if (includePcFolder) c.pcFolderPath ?? '',
          c.notes ?? '',
        ].map(csvEscape).join(';'),
      );
    }
  }
  final text = '${lines.join('\r\n')}\r\n';
  return Uint8List.fromList([0xEF, 0xBB, 0xBF, ...utf8.encode(text)]);
}
