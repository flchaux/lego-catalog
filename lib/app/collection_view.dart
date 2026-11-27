import '../data/catalog_database.dart' show normalizeSearch;
import '../data/database.dart';
import '../data/enums.dart';

const _unset = Object();

/// Critères de recherche et de filtre de la liste.
class CollectionFilter {
  const CollectionFilter({
    this.query = '',
    this.brand,
    this.theme,
    this.conditions = const {},
    this.yearFrom,
    this.yearTo,
  });

  /// Recherche par numéro ou par nom.
  final String query;
  final String? brand;
  final String? theme;

  /// États du set retenus (codes de [SetCondition]).
  final Set<String> conditions;
  final int? yearFrom;
  final int? yearTo;

  /// Nombre de critères actifs (hors recherche).
  int get activeCount =>
      (brand != null ? 1 : 0) +
      (theme != null ? 1 : 0) +
      (conditions.isNotEmpty ? 1 : 0) +
      (yearFrom != null || yearTo != null ? 1 : 0);

  CollectionFilter copyWith({
    String? query,
    Object? brand = _unset,
    Object? theme = _unset,
    Set<String>? conditions,
    Object? yearFrom = _unset,
    Object? yearTo = _unset,
  }) => CollectionFilter(
    query: query ?? this.query,
    brand: identical(brand, _unset) ? this.brand : brand as String?,
    theme: identical(theme, _unset) ? this.theme : theme as String?,
    conditions: conditions ?? this.conditions,
    yearFrom: identical(yearFrom, _unset) ? this.yearFrom : yearFrom as int?,
    yearTo: identical(yearTo, _unset) ? this.yearTo : yearTo as int?,
  );
}

/// Un set de la liste, avec ses exemplaires retenus par les filtres.
class CollectionItem {
  const CollectionItem({
    required this.set,
    required this.copies,
    required this.totalCopies,
    required this.missing,
    this.photo,
  });

  final SetEntry set;

  /// Exemplaires correspondant au statut et aux filtres.
  final List<CopyEntry> copies;

  /// Nombre total d'exemplaires du set.
  final int totalCopies;

  /// Pièces manquantes (exemplaires retenus).
  final int missing;

  /// Photo d'un exemplaire, utilisée si le set n'a pas d'image officielle.
  final PhotoEntry? photo;

  /// État affiché dans la liste.
  String get conditionLabel {
    final labels = {
      for (final c in copies)
        if (fromCode(SetCondition.values, c.condition) case final cond?)
          cond.label,
    };
    if (labels.isEmpty) return '';
    if (labels.length == 1) return labels.first;
    return 'États variés';
  }
}

/// Liste affichée et totaux.
class CollectionView {
  const CollectionView({
    required this.items,
    required this.copyCount,
    required this.pieces,
    required this.purchaseCents,
    required this.estimatedCents,
    required this.statusCounts,
    required this.totalSets,
    required this.brands,
    required this.themes,
    required this.years,
  });

  final List<CollectionItem> items;
  final int copyCount;
  final int pieces;
  final int purchaseCents;
  final int estimatedCents;

  /// Nombre de sets ayant au moins un exemplaire de chaque statut.
  final Map<CopyStatus, int> statusCounts;

  /// Nombre de fiches dans toute la collection.
  final int totalSets;

  /// Valeurs disponibles pour les filtres.
  final List<String> brands;
  final List<String> themes;
  final List<int> years;
}

/// Filtre, trie et totalise la collection.
CollectionView buildCollectionView({
  required List<SetEntry> sets,
  required List<CopyEntry> copies,
  required Map<String, int> missingByCopy,
  required Map<String, PhotoEntry> firstPhotos,
  required CollectionFilter filter,
  required CopyStatus? status,
  required String sortField,
  required bool ascending,
}) {
  final bySet = <String, List<CopyEntry>>{};
  for (final c in copies) {
    bySet.putIfAbsent(c.setId, () => []).add(c);
  }

  final statusCounts = {for (final s in CopyStatus.values) s: 0};
  for (final s in sets) {
    final seen = <CopyStatus>{};
    for (final c in bySet[s.id] ?? const <CopyEntry>[]) {
      seen.add(CopyStatus.of(c.status));
    }
    for (final st in seen) {
      statusCounts[st] = statusCounts[st]! + 1;
    }
  }

  final query = filter.query.trim().toLowerCase();
  final normalizedQuery = normalizeSearch(filter.query);

  final items = <CollectionItem>[];
  var copyCount = 0;
  var pieces = 0;
  var purchase = 0;
  var estimated = 0;
  for (final s in sets) {
    if (filter.brand != null && s.brand != filter.brand) continue;
    if (filter.theme != null && s.theme != filter.theme) continue;
    if (filter.yearFrom != null &&
        (s.year == null || s.year! < filter.yearFrom!)) {
      continue;
    }
    if (filter.yearTo != null && (s.year == null || s.year! > filter.yearTo!)) {
      continue;
    }
    if (query.isNotEmpty) {
      final byNumber = s.setNumber.toLowerCase().contains(query);
      final byName =
          normalizedQuery.isNotEmpty &&
          normalizeSearch(s.name).contains(normalizedQuery);
      if (!byNumber && !byName) continue;
    }
    final all = bySet[s.id] ?? const <CopyEntry>[];
    var retained = status == null
        ? all
        : all.where((c) => CopyStatus.of(c.status) == status).toList();
    if (status != null && retained.isEmpty) continue;
    if (filter.conditions.isNotEmpty) {
      retained = retained
          .where((c) => filter.conditions.contains(c.condition))
          .toList();
      if (retained.isEmpty) continue;
    }
    var missing = 0;
    PhotoEntry? photo;
    for (final c in retained) {
      copyCount++;
      pieces += s.pieceCount ?? 0;
      purchase += c.purchasePriceCents ?? 0;
      estimated += c.estimatedValueCents ?? 0;
      missing += missingByCopy[c.id] ?? 0;
      photo ??= firstPhotos[c.id];
    }
    items.add(
      CollectionItem(
        set: s,
        copies: retained,
        totalCopies: all.length,
        missing: missing,
        photo: photo,
      ),
    );
  }

  int compare(CollectionItem a, CollectionItem b) {
    final r = switch (sortField) {
      'nom' => normalizeSearch(
        a.set.name,
      ).compareTo(normalizeSearch(b.set.name)),
      'annee' => _compareNullable(a.set.year, b.set.year),
      'pieces' => _compareNullable(a.set.pieceCount, b.set.pieceCount),
      'ajout' => a.set.createdAt.compareTo(b.set.createdAt),
      _ => compareSetNumbers(a.set.setNumber, b.set.setNumber),
    };
    if (r != 0) return ascending ? r : -r;
    return compareSetNumbers(a.set.setNumber, b.set.setNumber);
  }

  items.sort(compare);

  final brands = {for (final s in sets) s.brand}.toList()..sort();
  final themes = {
    for (final s in sets)
      if (s.theme != null && s.theme!.isNotEmpty) s.theme!,
  }.toList()..sort((a, b) => normalizeSearch(a).compareTo(normalizeSearch(b)));
  final years = {
    for (final s in sets)
      if (s.year != null) s.year!,
  }.toList()..sort((a, b) => b.compareTo(a));

  return CollectionView(
    items: items,
    copyCount: copyCount,
    pieces: pieces,
    purchaseCents: purchase,
    estimatedCents: estimated,
    statusCounts: statusCounts,
    totalSets: sets.length,
    brands: brands,
    themes: themes,
    years: years,
  );
}

int _compareNullable(int? a, int? b) {
  if (a == null && b == null) return 0;
  if (a == null) return 1;
  if (b == null) return -1;
  return a.compareTo(b);
}

/// Tri « naturel » des numéros : 852-1 avant 10497-1, 75192-1 avant 75192-2.
int compareSetNumbers(String a, String b) {
  final re = RegExp(r'(\d+)|(\D+)');
  final pa = re.allMatches(a.toLowerCase()).map((m) => m.group(0)!).toList();
  final pb = re.allMatches(b.toLowerCase()).map((m) => m.group(0)!).toList();
  for (var i = 0; i < pa.length && i < pb.length; i++) {
    final na = int.tryParse(pa[i]);
    final nb = int.tryParse(pb[i]);
    final r = (na != null && nb != null)
        ? na.compareTo(nb)
        : pa[i].compareTo(pb[i]);
    if (r != 0) return r;
  }
  return pa.length.compareTo(pb.length);
}
