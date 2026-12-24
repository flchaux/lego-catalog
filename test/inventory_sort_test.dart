import 'package:collection_briques/data/database.dart';
import 'package:collection_briques/features/inventaire/inventory_sort.dart';
import 'package:flutter_test/flutter_test.dart';

var _order = 0;

SetPartEntry part(
  String num,
  String name,
  int colorId,
  String colorName,
  String rgb, {
  int quantity = 1,
  bool spare = false,
}) => SetPartEntry(
  id: '$num-$colorId-$spare',
  updatedAt: 0,
  deleted: false,
  setId: 's',
  partNum: num,
  partName: name,
  colorId: colorId,
  colorName: colorName,
  colorRgb: rgb,
  quantity: quantity,
  isSpare: spare,
  sortOrder: _order++,
);

void main() {
  final parts = [
    part('3001', 'Brick 2 x 4', 15, 'White', 'FFFFFF', quantity: 6),
    part('3023', 'Plate 1 x 2', 72, 'Dark Bluish Gray', '6C6E68', quantity: 40),
    part('3003', 'Brick 2 x 2', 4, 'Red', 'C91A09', quantity: 2),
    part('3069b', 'Tile 1 x 2', 0, 'Black', '05131D', quantity: 12),
    part('973pr1', 'Torso Han Solo', 1, 'Blue', '0055BF'),
    part('3024', 'Plate 1 x 1', 47, 'Trans-Clear', 'FCFCFC', quantity: 4),
    part('3005', 'Brick 1 x 1', 14, 'Yellow', 'F2CD37', quantity: 3),
    part('3001', 'Brick 2 x 4', 71, 'Light Bluish Gray', 'A0A5A9', quantity: 8),
    part(
      '3023',
      'Plate 1 x 2',
      71,
      'Light Bluish Gray',
      'A0A5A9',
      quantity: 20,
    ),
    part('3003', 'Brick 2 x 2', 4, 'Red', 'C91A09', spare: true),
    part('3024', 'Plate 1 x 1', 0, 'Black', '05131D', spare: true),
  ];
  final missing = {partKey('3003', 4, false): 2, partKey('3001', 15, false): 1};

  List<InventoryItem> build(
    InventorySort sort, {
    String query = '',
    bool onlyMissing = false,
  }) => buildInventoryList(
    parts: parts,
    missingByKey: missing,
    sort: sort,
    query: query,
    onlyMissing: onlyMissing,
  );

  /// Lignes de pièces « référence/couleur », titres « # titre ».
  List<String> describe(List<InventoryItem> items) => [
    for (final i in items)
      switch (i) {
        InventoryHeader h => '# ${h.title}',
        InventoryPartItem p => '${p.part.partNum}/${p.part.colorName}',
      },
  ];

  test('par défaut : couleurs voisines regroupées, rechange à la fin', () {
    expect(InventorySort.of(null), InventorySort.couleur);
    expect(InventorySort.of('inconnu'), InventorySort.couleur);
    expect(describe(build(InventorySort.couleur)), [
      '# Black',
      '3069b/Black',
      '# Dark Bluish Gray',
      '3023/Dark Bluish Gray',
      '# Light Bluish Gray',
      '3001/Light Bluish Gray',
      '3023/Light Bluish Gray',
      '# White',
      '3001/White',
      '# Red',
      '3003/Red',
      '# Yellow',
      '3005/Yellow',
      '# Blue',
      '973pr1/Blue',
      '# Trans-Clear',
      '3024/Trans-Clear',
      '# Pièces de rechange',
      '3024/Black',
      '3003/Red',
    ]);
    final gray = build(InventorySort.couleur)
        .whereType<InventoryHeader>()
        .firstWhere((h) => h.title == 'Light Bluish Gray');
    expect(gray.quantity, 28);
    expect(gray.colorRgb, 'A0A5A9');
  });

  test('par nom, sans titres de couleur', () {
    expect(describe(build(InventorySort.nom)), [
      '3005/Yellow',
      '3003/Red',
      '3001/Light Bluish Gray',
      '3001/White',
      '3024/Trans-Clear',
      '3023/Dark Bluish Gray',
      '3023/Light Bluish Gray',
      '3069b/Black',
      '973pr1/Blue',
      '# Pièces de rechange',
      '3003/Red',
      '3024/Black',
    ]);
  });

  test('par référence, dans l\'ordre numérique', () {
    expect(describe(build(InventorySort.reference)).take(9), [
      '973pr1/Blue',
      '3001/Light Bluish Gray',
      '3001/White',
      '3003/Red',
      '3005/Yellow',
      '3023/Dark Bluish Gray',
      '3023/Light Bluish Gray',
      '3024/Trans-Clear',
      '3069b/Black',
    ]);
  });

  test('par quantité prévue, de la plus grande à la plus petite', () {
    expect(describe(build(InventorySort.quantite)).take(4), [
      '3023/Dark Bluish Gray',
      '3023/Light Bluish Gray',
      '3069b/Black',
      '3001/Light Bluish Gray',
    ]);
  });

  test('manquantes en premier', () {
    final items = build(InventorySort.manquantes);
    expect(describe(items).take(2), ['3003/Red', '3001/White']);
    expect((items.first as InventoryPartItem).missing, 2);
  });

  test('la recherche et le filtre des manquantes restent actifs', () {
    expect(describe(build(InventorySort.nom, query: 'plate 1 x 1')), [
      '3024/Trans-Clear',
      '# Pièces de rechange',
      '3024/Black',
    ]);
    expect(describe(build(InventorySort.couleur, onlyMissing: true)), [
      '# White',
      '3001/White',
      '# Red',
      '3003/Red',
    ]);
  });

  test('rang des couleurs : neutres du noir au blanc, puis arc-en-ciel', () {
    ColorRank rank(String rgb, [String name = '']) => ColorRank.of(rgb, name);
    expect(rank('05131D').compareTo(rank('6C6E68')), lessThan(0));
    expect(rank('FFFFFF').compareTo(rank('C91A09')), lessThan(0));
    expect(rank('C91A09').compareTo(rank('FE8A18')), lessThan(0));
    expect(rank('F2CD37').compareTo(rank('237841')), lessThan(0));
    expect(rank('237841').compareTo(rank('0055BF')), lessThan(0));
    expect(rank('0055BF').compareTo(rank('C870A0')), lessThan(0));
    // Rouge foncé (teinte proche de 360°) rangé avec les rouges.
    expect(rank('720E0F').compareTo(rank('FE8A18')), lessThan(0));
    // Couleurs transparentes après les opaques, couleur inconnue à la fin.
    expect(
      rank('FFFFFF', 'Trans-Clear').compareTo(rank('C870A0')),
      greaterThan(0),
    );
    expect(rank('').compareTo(rank('C870A0')), greaterThan(0));
  });
}
