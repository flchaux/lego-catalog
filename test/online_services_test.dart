import 'dart:convert';

import 'package:collection_briques/services/brickset_api.dart';
import 'package:collection_briques/services/rebrickable/rebrickable_api.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

Map<String, Object?> _part(
  String num,
  int colorId,
  int qty, {
  bool spare = false,
  List<String>? bl,
  int? blColor,
}) => {
  'id': 1,
  'inv_part_id': 1,
  'part': {
    'part_num': num,
    'name': 'Pièce $num',
    'part_img_url': 'https://cdn.rebrickable.com/media/parts/$num.jpg',
    'external_ids': {'BrickLink': ?bl},
  },
  'color': {
    'id': colorId,
    'name': 'Couleur $colorId',
    'rgb': 'C91A09',
    'external_ids': {
      if (blColor != null)
        'BrickLink': {
          'ext_ids': [blColor],
          'ext_descrs': [
            ['Red'],
          ],
        },
    },
  },
  'set_num': '75192-1',
  'quantity': qty,
  'is_spare': spare,
  'element_id': '300121',
};

/// Réponse JSON encodée en UTF-8, comme celles des vrais services.
http.Response jsonResponse(Object body, [int status = 200]) => http.Response(
  jsonEncode(body),
  status,
  headers: {'content-type': 'application/json; charset=utf-8'},
);

void main() {
  group('Rebrickable', () {
    test('inventaire paginé avec références BrickLink', () async {
      final requests = <Uri>[];
      final client = MockClient((request) async {
        requests.add(request.url);
        expect(request.headers['Authorization'], 'key ma-cle');
        if (request.url.path.endsWith('/parts/') &&
            request.url.queryParameters['page'] == null) {
          return jsonResponse({
            'count': 3,
            'next': 'https://rebrickable.com/api/v3/lego/sets/75192-1/parts/?page=2',
            'results': [
              _part('3001', 4, 2, bl: ['3001'], blColor: 5),
              _part('3003', 1, 1, spare: true),
            ],
          });
        }
        if (request.url.queryParameters['page'] == '2') {
          return jsonResponse({
            'count': 3,
            'next': null,
            'results': [
              _part('973pr1', 15, 1, bl: ['973pb0001'], blColor: 1),
            ],
          });
        }
        return http.Response('{}', 404);
      });
      final api = RebrickableApi(
        client: client,
        apiKey: 'ma-cle',
        minInterval: Duration.zero,
      );
      final parts = await api.fetchInventory('75192-1');
      expect(parts.length, 3);
      expect(parts[0].partNum, '3001');
      expect(parts[0].blPartId, '3001');
      expect(parts[0].blColorId, 5);
      expect(parts[0].colorRgb, 'C91A09');
      expect(parts[0].quantity, 2);
      expect(parts[1].isSpare, isTrue);
      expect(parts[1].blPartId, isNull);
      expect(parts[2].blPartId, '973pb0001');
      expect(requests.first.queryParameters['inc_minifig_parts'], '1');
    });

    test('nombre de minifigs', () async {
      final client = MockClient(
        (request) async => jsonResponse({
          'count': 2,
          'next': null,
          'results': [
            {'set_num': 'fig-000001', 'quantity': 1},
            {'set_num': 'fig-000002', 'quantity': 3},
          ],
        }),
      );
      final api = RebrickableApi(
        client: client,
        apiKey: 'k',
        minInterval: Duration.zero,
      );
      expect(await api.fetchMinifigCount('75192-1'), 4);
    });

    test('clé refusée et set inconnu', () async {
      final refused = RebrickableApi(
        client: MockClient((_) async => http.Response('{}', 401)),
        apiKey: 'mauvaise',
        minInterval: Duration.zero,
      );
      await expectLater(
        refused.checkKey(),
        throwsA(isA<ApiException>().having((e) => e.invalidKey, 'clé', true)),
      );
      final unknown = RebrickableApi(
        client: MockClient((_) async => http.Response('{}', 404)),
        apiKey: 'k',
        minInterval: Duration.zero,
      );
      await expectLater(
        unknown.fetchInventory('0-1'),
        throwsA(isA<ApiException>().having((e) => e.notFound, 'absent', true)),
      );
    });
  });

  group('Brickset', () {
    Map<String, Object?> falcon() => {
      'setID': 26725,
      'number': '75192',
      'numberVariant': 1,
      'name': 'Millennium Falcon',
      'year': 2017,
      'theme': 'Star Wars',
      'subtheme': 'Ultimate Collector Series',
      'pieces': 7541,
      'minifigs': 8,
      'image': {
        'imageURL': 'https://images.brickset.com/sets/images/75192-1.jpg',
      },
      'barcode': {'EAN': '5702015869935', 'UPC': '673419267656'},
      'extendedData': {
        'description':
            '<p>Le vaisseau&nbsp;le plus <b>rapide</b> de la galaxie&#39;.</p>',
      },
    };

    test('recherche par code-barres EAN et UPC', () async {
      late Uri seen;
      final client = MockClient((request) async {
        seen = request.url;
        return jsonResponse({
          'status': 'success',
          'matches': 1,
          'sets': [falcon()],
        });
      });
      final api = BricksetApi(client: client, apiKey: 'cle');
      final found = await api.findByBarcode('5702015869935');
      expect(found, isNotNull);
      expect(found!.setNumber, '75192-1');
      expect(seen.path, endsWith('/getSets'));
      expect(seen.queryParameters['apiKey'], 'cle');
      expect(
        jsonDecode(seen.queryParameters['params']!)['query'],
        '5702015869935',
      );
      expect(found.matchesBarcode('673419267656'), isTrue);
      expect(found.matchesBarcode('0673419267656'), isTrue);
      expect(found.matchesBarcode('123'), isFalse);
    });

    test('description nettoyée du HTML', () async {
      final client = MockClient(
        (_) async => jsonResponse({
          'status': 'success',
          'matches': 1,
          'sets': [falcon()],
        }),
      );
      final found = await BricksetApi(
        client: client,
        apiKey: 'k',
      ).findByNumber('75192-1');
      expect(found!.description, "Le vaisseau le plus rapide de la galaxie'.");
      expect(found.minifigs, 8);
    });

    test('aucun résultat et clé refusée', () async {
      final none = BricksetApi(
        client: MockClient(
          (_) async =>
              jsonResponse({'status': 'success', 'matches': 0, 'sets': []}),
        ),
        apiKey: 'k',
      );
      expect(await none.findByBarcode('5702015869935'), isNull);
      final refused = BricksetApi(
        client: MockClient(
          (_) async =>
              jsonResponse({'status': 'error', 'message': 'Invalid API key'}),
        ),
        apiKey: 'k',
      );
      await expectLater(
        refused.checkKey(),
        throwsA(isA<ApiException>().having((e) => e.invalidKey, 'clé', true)),
      );
    });
  });
}
