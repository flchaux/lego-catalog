import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import 'api_exception.dart';

/// Set trouvé sur Brickset.
class BricksetSet {
  const BricksetSet({
    required this.number,
    required this.variant,
    required this.name,
    this.year,
    this.theme,
    this.subtheme,
    this.pieces,
    this.minifigs,
    this.description,
    this.imageUrl,
    this.ean,
    this.upc,
  });

  final String number;
  final int variant;
  final String name;
  final int? year;
  final String? theme;
  final String? subtheme;
  final int? pieces;
  final int? minifigs;
  final String? description;
  final String? imageUrl;
  final String? ean;
  final String? upc;

  /// Numéro au format Rebrickable : 75192-1.
  String get setNumber => '$number-$variant';

  factory BricksetSet.fromJson(Map<String, Object?> json) {
    final barcode = json['barcode'];
    final image = json['image'];
    final extended = json['extendedData'];
    String? text(Object? v) =>
        v is String && v.trim().isNotEmpty ? v.trim() : null;
    int? integer(Object? v) => switch (v) {
      final int i => i,
      final num n => n.toInt(),
      final String s => int.tryParse(s),
      _ => null,
    };
    return BricksetSet(
      number: '${json['number'] ?? ''}',
      variant: integer(json['numberVariant']) ?? 1,
      name: text(json['name']) ?? '',
      year: integer(json['year']),
      theme: text(json['theme']),
      subtheme: text(json['subtheme']),
      pieces: integer(json['pieces']),
      minifigs: integer(json['minifigs']),
      description: extended is Map<String, Object?>
          ? cleanHtml(text(extended['description']))
          : null,
      imageUrl: image is Map<String, Object?> ? text(image['imageURL']) : null,
      ean: barcode is Map<String, Object?> ? text(barcode['EAN']) : null,
      upc: barcode is Map<String, Object?> ? text(barcode['UPC']) : null,
    );
  }

  bool matchesBarcode(String code) {
    final c = _digits(code);
    if (c.isEmpty) return false;
    bool same(String? v) {
      if (v == null) return false;
      final d = _digits(v);
      // Un code UPC-A (12 chiffres) est aussi lu comme EAN-13 précédé d'un 0.
      return d == c || '0$d' == c || d == '0$c';
    }

    return same(ean) || same(upc);
  }
}

String _digits(String s) => s.replaceAll(RegExp(r'[^0-9]'), '');

/// Accès à l'API Brickset v3 : recherche par code-barres et description.
///
/// La clé API, gratuite, se demande sur brickset.com et se saisit dans les
/// réglages.
class BricksetApi {
  BricksetApi({
    required this.client,
    required this.apiKey,
    this.baseUrl = 'https://brickset.com/api/v3.asmx/',
  });

  final http.Client client;
  final String apiKey;
  final String baseUrl;

  Future<Map<String, Object?>> _call(
    String method,
    Map<String, String> query,
  ) async {
    final uri = Uri.parse('$baseUrl$method')
        .replace(queryParameters: {'apiKey': apiKey.trim(), ...query});
    final response = await client.get(uri).timeout(const Duration(seconds: 40));
    if (response.statusCode != 200) {
      throw ApiException(
        'Erreur Brickset (${response.statusCode}).',
        statusCode: response.statusCode,
      );
    }
    final body = jsonDecode(utf8.decode(response.bodyBytes));
    if (body is! Map<String, Object?>) {
      throw const ApiException('Réponse inattendue de Brickset.');
    }
    if (body['status'] != 'success') {
      final message = '${body['message'] ?? ''}';
      final invalid = message.toLowerCase().contains('key');
      throw ApiException(
        invalid ? 'Clé API Brickset refusée.' : 'Brickset : $message',
        invalidKey: invalid,
      );
    }
    return body;
  }

  /// Vérifie la clé API.
  Future<void> checkKey() async {
    await _call('checkKey', const {});
  }

  Future<List<BricksetSet>> _getSets(Map<String, Object> params) async {
    final body = await _call('getSets', {
      'userHash': '',
      'params': jsonEncode(params),
    });
    final sets = body['sets'];
    if (sets is! List) return const [];
    return [
      for (final s in sets)
        if (s is Map<String, Object?>) BricksetSet.fromJson(s),
    ];
  }

  /// Cherche un set à partir du code-barres EAN ou UPC de sa boîte.
  Future<BricksetSet?> findByBarcode(String code) async {
    final results = await _getSets({'query': code.trim(), 'pageSize': 20});
    for (final s in results) {
      if (s.matchesBarcode(code)) return s;
    }
    // Brickset a trouvé un seul set pour ce code : on le retient.
    if (results.length == 1) return results.first;
    return null;
  }

  /// Fiche d'un set (75192-1), avec sa description.
  Future<BricksetSet?> findByNumber(String setNumber) async {
    final number = setNumber.contains('-') ? setNumber : '$setNumber-1';
    final results = await _getSets({'setNumber': number, 'extendedData': 1});
    return results.isEmpty ? null : results.first;
  }
}

/// Retire les balises HTML d'une description et décode les entités usuelles.
String? cleanHtml(String? html) {
  if (html == null) return null;
  var s = html
      .replaceAll(RegExp(r'<\s*br\s*/?>', caseSensitive: false), '\n')
      .replaceAll(RegExp(r'</\s*p\s*>', caseSensitive: false), '\n\n')
      .replaceAll(RegExp(r'<li[^>]*>', caseSensitive: false), '\n• ')
      .replaceAll(RegExp(r'<[^>]+>'), '');
  const entities = {
    '&nbsp;': ' ',
    '&amp;': '&',
    '&quot;': '"',
    '&#39;': "'",
    '&apos;': "'",
    '&lt;': '<',
    '&gt;': '>',
    '&rsquo;': '’',
    '&lsquo;': '‘',
    '&ldquo;': '“',
    '&rdquo;': '”',
    '&hellip;': '…',
    '&eacute;': 'é',
    '&egrave;': 'è',
    '&agrave;': 'à',
    '&ccedil;': 'ç',
    '&trade;': '™',
    '&reg;': '®',
    '&copy;': '©',
  };
  entities.forEach((k, v) => s = s.replaceAll(k, v));
  s = s.replaceAllMapped(
    RegExp(r'&#(\d+);'),
    (m) => String.fromCharCode(int.parse(m.group(1)!)),
  );
  s = s.replaceAll(RegExp(r'[ \t]+'), ' ');
  s = s.replaceAll(RegExp(r'\n\s*\n\s*\n+'), '\n\n');
  s = s.trim();
  return s.isEmpty ? null : s;
}
