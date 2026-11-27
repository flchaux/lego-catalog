import 'dart:convert';
import 'dart:typed_data';

import 'package:collection_briques/app/format.dart';
import 'package:collection_briques/data/database.dart';
import 'package:collection_briques/services/bricklink.dart';
import 'package:collection_briques/services/csv_export.dart';
import 'package:collection_briques/services/files_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;

SetPartEntry part(
  String num,
  int color, {
  String? bl,
  int? blColor,
  bool spare = false,
}) => SetPartEntry(
  id: '$num-$color-$spare',
  updatedAt: 0,
  deleted: false,
  setId: 's',
  partNum: num,
  partName: 'Pièce $num',
  colorId: color,
  colorName: 'Couleur $color',
  quantity: 10,
  isSpare: spare,
  blPartId: bl,
  blColorId: blColor,
  sortOrder: 0,
);

MissingPartEntry missing(
  String num,
  int color,
  int qty, {
  bool spare = false,
}) => MissingPartEntry(
  id: 'm-$num-$color-$spare',
  updatedAt: 0,
  deleted: false,
  copyId: 'c',
  partNum: num,
  colorId: color,
  isSpare: spare,
  quantity: qty,
);

void main() {
  group('Wanted List BrickLink', () {
    test('format XML, regroupement et pièces sans correspondance', () {
      final parts = [
        part('3001', 4, bl: '3001', blColor: 5),
        part('3001', 4, bl: '3001', blColor: 5, spare: true),
        part('973pr1', 15, bl: '973pb0001', blColor: 1),
        part('99999', 1),
      ];
      final list = buildWantedList(parts, [
        missing('3001', 4, 2),
        missing('3001', 4, 1, spare: true),
        missing('973pr1', 15, 1),
        missing('99999', 1, 3),
      ]);
      expect(list.itemCount, 2);
      expect(
        list.xml,
        '<INVENTORY>\n'
        '  <ITEM>\n'
        '    <ITEMTYPE>P</ITEMTYPE>\n'
        '    <ITEMID>3001</ITEMID>\n'
        '    <COLOR>5</COLOR>\n'
        '    <MINQTY>3</MINQTY>\n'
        '  </ITEM>\n'
        '  <ITEM>\n'
        '    <ITEMTYPE>P</ITEMTYPE>\n'
        '    <ITEMID>973pb0001</ITEMID>\n'
        '    <COLOR>1</COLOR>\n'
        '    <MINQTY>1</MINQTY>\n'
        '  </ITEM>\n'
        '</INVENTORY>\n',
      );
      expect(list.unmapped.single.part.partNum, '99999');
      expect(list.unmapped.single.quantity, 3);
    });

    test('caractères spéciaux échappés', () {
      final list = buildWantedList(
        [part('a&b<c>', 1, bl: 'a&b<c>', blColor: 2)],
        [missing('a&b<c>', 1, 1)],
      );
      expect(list.xml, contains('<ITEMID>a&amp;b&lt;c&gt;</ITEMID>'));
    });

    test('adresse BrickLink avec la version du set', () {
      expect(
        bricklinkSetUrl('75192').toString(),
        'https://www.bricklink.com/v2/catalog/catalogitem.page?S=75192-1',
      );
      expect(bricklinkSetUrl('75192-2').toString(), endsWith('S=75192-2'));
    });
  });

  group('export CSV', () {
    test('séparateur point-virgule, BOM, montants à virgule', () {
      const set = SetEntry(
        id: 's1',
        updatedAt: 0,
        deleted: false,
        createdAt: 0,
        brand: 'Lego',
        setNumber: '75192-1',
        name: 'Millennium Falcon; UCS',
        theme: 'Star Wars',
        year: 2017,
        pieceCount: 7541,
        source: 'rebrickable',
        inventoryLoaded: false,
        bricksetChecked: false,
      );
      const copy = CopyEntry(
        id: 'c1',
        updatedAt: 0,
        deleted: false,
        createdAt: 0,
        setId: 's1',
        status: 'possede',
        origin: 'achat_neuf',
        purchaseDate: '2024-12-24',
        purchasePriceCents: 79999,
        estimatedValueCents: 120050,
        condition: 'neuf_scelle',
        stickersApplied: false,
        notes: 'Cadeau "de Noël"',
      );
      final bytes = buildCollectionCsv(
        [set],
        {
          's1': [copy],
        },
        missingByCopy: {'c1': 2},
      );
      expect(bytes.sublist(0, 3), [0xEF, 0xBB, 0xBF]);
      final text = utf8.decode(bytes.sublist(3));
      final lines = text.trim().split('\r\n');
      expect(lines.length, 2);
      expect(lines.first, startsWith('Marque;Numéro;Nom;'));
      expect(lines[1], contains('"Millennium Falcon; UCS"'));
      expect(
        lines[1],
        contains(';Possédé;Achat neuf;;24/12/2024;799,99;1200,50;Neuf scellé;'),
      );
      expect(lines[1], contains(';Non posés;'));
      expect(lines[1], contains('"Cadeau ""de Noël"""'));
      expect(lines[1], contains(';2;'));
    });
  });

  group('mise en forme', () {
    test('montants en euros', () {
      expect(formatEuros(123456), '1 234,56 €');
      expect(formatEuros(5), '0,05 €');
      expect(formatEurosPlain(-150), '-1,50');
      expect(parseEuros('1 234,56 €'), 123456);
      expect(parseEuros('12.5'), 1250);
      expect(parseEuros('1.234,50'), 123450);
      expect(parseEuros(''), isNull);
      expect(() => parseEuros('abc'), throwsFormatException);
    });

    test('dates', () {
      expect(formatIsoDate('2026-11-27'), '27/11/2026');
      expect(toIsoDate(DateTime(2026, 1, 5)), '2026-01-05');
      expect(parseIsoDate('2026-01-05'), DateTime(2026, 1, 5));
      expect(formatBytes(1536), '1,5 Ko');
      expect(plural(1, 'set'), '1 set');
      expect(plural(3, 'pièce'), '3 pièces');
    });
  });

  test('photo réduite à 2000 pixels de côté, en JPEG', () {
    final big = img.Image(width: 3000, height: 1200);
    img.fill(big, color: img.ColorRgb8(200, 30, 30));
    final input = Uint8List.fromList(img.encodePng(big));
    final out = reduceImageBytes(input);
    final decoded = img.decodeJpg(out)!;
    expect(decoded.width, 2000);
    expect(decoded.height, 800);

    final small = img.Image(width: 800, height: 600);
    final out2 = reduceImageBytes(Uint8List.fromList(img.encodePng(small)));
    expect(img.decodeJpg(out2)!.width, 800);
  });
}
