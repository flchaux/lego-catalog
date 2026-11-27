import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../data/queries.dart';
import '../api_exception.dart';

export '../api_exception.dart';

/// Accès à l'API Rebrickable v3 (inventaires et nombre de minifigs).
///
/// La clé API est saisie dans les réglages. Rebrickable limite le rythme des
/// appels (environ un par seconde) : les appels sont espacés.
class RebrickableApi {
  RebrickableApi({
    required this.client,
    required this.apiKey,
    this.baseUrl = 'https://rebrickable.com/api/v3/lego/',
    this.minInterval = const Duration(milliseconds: 1100),
  });

  final http.Client client;
  final String apiKey;
  final String baseUrl;
  final Duration minInterval;

  DateTime? _lastCall;

  Future<Map<String, Object?>> _get(Uri uri) async {
    for (var attempt = 0; ; attempt++) {
      final last = _lastCall;
      if (last != null && minInterval > Duration.zero) {
        final wait = minInterval - DateTime.now().difference(last);
        if (wait > Duration.zero) await Future<void>.delayed(wait);
      }
      _lastCall = DateTime.now();
      final response = await client
          .get(
            uri,
            headers: {
              'Authorization': 'key ${apiKey.trim()}',
              'Accept': 'application/json',
            },
          )
          .timeout(const Duration(seconds: 40));
      switch (response.statusCode) {
        case 200:
          final body = jsonDecode(utf8.decode(response.bodyBytes));
          if (body is Map<String, Object?>) return body;
          throw const ApiException('Réponse inattendue de Rebrickable.');
        case 401:
        case 403:
          throw ApiException(
            'Clé API Rebrickable refusée.',
            statusCode: response.statusCode,
            invalidKey: true,
          );
        case 404:
          throw const ApiException(
            'Set inconnu de Rebrickable.',
            statusCode: 404,
          );
        case 429:
          if (attempt >= 4) {
            throw const ApiException(
              'Rebrickable demande de patienter. Réessaie plus tard.',
              statusCode: 429,
            );
          }
          await Future<void>.delayed(Duration(seconds: 3 * (attempt + 1)));
          continue;
        default:
          throw ApiException(
            'Erreur Rebrickable (${response.statusCode}).',
            statusCode: response.statusCode,
          );
      }
    }
  }

  /// Vérifie la clé API.
  Future<void> checkKey() async {
    await _get(Uri.parse('${baseUrl}colors/?page_size=1'));
  }

  /// Inventaire officiel complet d'un set, pièces des minifigs comprises.
  Future<List<InventoryPart>> fetchInventory(String setNum) async {
    final parts = <InventoryPart>[];
    Uri? next = Uri.parse(
      '${baseUrl}sets/${Uri.encodeComponent(setNum)}/parts/'
      '?page_size=1000&inc_part_details=1&inc_color_details=1&inc_minifig_parts=1',
    );
    while (next != null) {
      final page = await _get(next);
      final results = page['results'];
      if (results is List) {
        for (final r in results) {
          if (r is Map<String, Object?>) {
            final part = parseInventoryPart(r);
            if (part != null) parts.add(part);
          }
        }
      }
      final nextUrl = page['next'];
      next = nextUrl is String && nextUrl.isNotEmpty
          ? Uri.parse(nextUrl)
          : null;
    }
    return parts;
  }

  /// Nombre de minifigs d'un set.
  Future<int> fetchMinifigCount(String setNum) async {
    var total = 0;
    Uri? next = Uri.parse(
      '${baseUrl}sets/${Uri.encodeComponent(setNum)}/minifigs/?page_size=1000',
    );
    while (next != null) {
      final page = await _get(next);
      final results = page['results'];
      if (results is List) {
        for (final r in results) {
          if (r is Map<String, Object?>) {
            total += _asInt(r['quantity']) ?? 1;
          }
        }
      }
      final nextUrl = page['next'];
      next = nextUrl is String && nextUrl.isNotEmpty
          ? Uri.parse(nextUrl)
          : null;
    }
    return total;
  }
}

/// Convertit une ligne d'inventaire de l'API en [InventoryPart].
InventoryPart? parseInventoryPart(Map<String, Object?> r) {
  final part = r['part'];
  final color = r['color'];
  if (part is! Map<String, Object?> || color is! Map<String, Object?>) {
    return null;
  }
  final partNum = part['part_num'];
  final colorId = _asInt(color['id']);
  if (partNum is! String || colorId == null) return null;

  String? blPart;
  final partExt = part['external_ids'];
  if (partExt is Map<String, Object?>) {
    final bl = partExt['BrickLink'];
    if (bl is List && bl.isNotEmpty) blPart = '${bl.first}';
  }

  int? blColor;
  final colorExt = color['external_ids'];
  if (colorExt is Map<String, Object?>) {
    final bl = colorExt['BrickLink'];
    if (bl is Map<String, Object?>) {
      final ids = bl['ext_ids'];
      if (ids is List && ids.isNotEmpty) blColor = _asInt(ids.first);
    }
  }

  final rgb = color['rgb'];
  final img = part['part_img_url'];
  final element = r['element_id'];
  return InventoryPart(
    partNum: partNum,
    partName: (part['name'] as String?) ?? partNum,
    colorId: colorId,
    colorName: (color['name'] as String?) ?? '',
    colorRgb: rgb is String && rgb.isNotEmpty ? rgb : null,
    quantity: _asInt(r['quantity']) ?? 1,
    isSpare: r['is_spare'] == true,
    blPartId: blPart,
    blColorId: blColor,
    imageUrl: img is String && img.isNotEmpty ? img : null,
    elementId: element == null ? null : '$element',
  );
}

int? _asInt(Object? v) => switch (v) {
  final int i => i,
  final num n => n.toInt(),
  final String s => int.tryParse(s),
  _ => null,
};
