import 'package:collection_briques/app/collection_view.dart';
import 'package:collection_briques/data/database.dart';
import 'package:collection_briques/data/enums.dart';
import 'package:flutter_test/flutter_test.dart';

SetEntry set(
  String id,
  String number,
  String name, {
  String brand = 'Lego',
  String? theme,
  int? year,
  int? pieces,
  int created = 0,
}) => SetEntry(
  id: id,
  updatedAt: 0,
  deleted: false,
  createdAt: created,
  brand: brand,
  setNumber: number,
  name: name,
  theme: theme,
  year: year,
  pieceCount: pieces,
  source: 'manuel',
  inventoryLoaded: false,
  bricksetChecked: false,
);

CopyEntry copy(
  String id,
  String setId, {
  String status = 'possede',
  String? condition,
  int? price,
  int? value,
}) => CopyEntry(
  id: id,
  updatedAt: 0,
  deleted: false,
  createdAt: 0,
  setId: setId,
  status: status,
  condition: condition,
  purchasePriceCents: price,
  estimatedValueCents: value,
);

void main() {
  final sets = [
    set(
      'a',
      '75192-1',
      'Millennium Falcon',
      theme: 'Star Wars',
      year: 2017,
      pieces: 7541,
      created: 3,
    ),
    set(
      'b',
      '10497-1',
      'Galaxy Explorer',
      theme: 'Icons',
      year: 2022,
      pieces: 1254,
      created: 1,
    ),
    set(
      'c',
      '852-1',
      'Château fort',
      theme: 'Castle',
      year: 1984,
      pieces: 500,
      created: 2,
    ),
    set(
      'd',
      '2400',
      'Char',
      brand: 'Cobi',
      theme: 'Histoire',
      year: 2020,
      pieces: 300,
    ),
  ];
  final copies = [
    copy('a1', 'a', condition: 'neuf_scelle', price: 80000, value: 120000),
    copy('a2', 'a', condition: 'monte', price: 70000, value: 90000),
    copy('b1', 'b', status: 'souhaite', value: 10000),
    copy('c1', 'c', condition: 'monte', price: 3000, value: 15000),
    copy('d1', 'd', status: 'vendu', price: 5000),
  ];

  CollectionView view({
    CollectionFilter filter = const CollectionFilter(),
    CopyStatus? status = CopyStatus.possede,
    String sort = 'numero',
    bool asc = true,
  }) => buildCollectionView(
    sets: sets,
    copies: copies,
    missingByCopy: const {'c1': 4},
    firstPhotos: const {},
    filter: filter,
    status: status,
    sortField: sort,
    ascending: asc,
  );

  test('statut possédé par défaut et totaux recalculés', () {
    final v = view();
    expect(v.items.map((i) => i.set.setNumber), ['852-1', '75192-1']);
    expect(v.copyCount, 3);
    expect(v.pieces, 7541 * 2 + 500);
    expect(v.purchaseCents, 80000 + 70000 + 3000);
    expect(v.estimatedCents, 120000 + 90000 + 15000);
    expect(v.items.first.missing, 4);
    expect(v.statusCounts[CopyStatus.souhaite], 1);
    expect(v.statusCounts[CopyStatus.vendu], 1);
  });

  test('tous les statuts', () {
    expect(view(status: null).items.length, 4);
  });

  test('filtres combinables : thème, état, année, marque', () {
    expect(
      view(filter: const CollectionFilter(theme: 'Star Wars'))
          .items
          .single
          .copies
          .length,
      2,
    );
    final sealed = view(
      filter: const CollectionFilter(conditions: {'neuf_scelle'}),
    );
    expect(sealed.items.single.set.id, 'a');
    expect(sealed.copyCount, 1);
    expect(sealed.estimatedCents, 120000);
    expect(
      view(filter: const CollectionFilter(yearFrom: 2000)).items.single.set.id,
      'a',
    );
    expect(
      view(
        status: null,
        filter: const CollectionFilter(brand: 'Cobi'),
      ).items.single.set.id,
      'd',
    );
  });

  test('recherche par numéro ou par nom, sans accents', () {
    expect(
      view(filter: const CollectionFilter(query: '75192')).items.single.set.id,
      'a',
    );
    expect(
      view(filter: const CollectionFilter(query: 'chateau'))
          .items
          .single
          .set
          .id,
      'c',
    );
    expect(view(filter: const CollectionFilter(query: 'xyz')).items, isEmpty);
  });

  test('tris', () {
    List<String> ids(String sort, {bool asc = true}) => view(
      status: null,
      sort: sort,
      asc: asc,
    ).items.map((i) => i.set.id).toList();
    expect(ids('numero'), ['c', 'd', 'b', 'a']);
    expect(ids('nom'), ['d', 'c', 'b', 'a']);
    expect(ids('annee'), ['c', 'a', 'd', 'b']);
    expect(ids('pieces', asc: false), ['a', 'b', 'c', 'd']);
    expect(ids('ajout'), ['d', 'b', 'c', 'a']);
  });

  test('tri naturel des numéros', () {
    expect(compareSetNumbers('852-1', '10497-1'), lessThan(0));
    expect(compareSetNumbers('75192-1', '75192-2'), lessThan(0));
    expect(compareSetNumbers('6000', '6000-1'), lessThan(0));
  });
}
