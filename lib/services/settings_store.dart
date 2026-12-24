import 'dart:convert';
import 'dart:io';

/// Réglages propres à cet appareil, enregistrés dans settings.json.
///
/// Ils ne font pas partie de l'archive d'export : les clés API restent sur
/// l'appareil où elles ont été saisies.
class AppSettings {
  const AppSettings({
    this.rebrickableKey = '',
    this.bricksetKey = '',
    this.gridView = false,
    this.sortField = 'numero',
    this.sortAscending = true,
    this.statusFilter = 'possede',
    this.inventorySort = 'couleur',
  });

  /// Clé API Rebrickable (inventaires, nombre de minifigs).
  final String rebrickableKey;

  /// Clé API Brickset (codes-barres, descriptions).
  final String bricksetKey;

  /// Affichage de la liste en grille d'images.
  final bool gridView;

  /// Tri de la liste : numero, nom, annee, pieces, ajout.
  final String sortField;
  final bool sortAscending;

  /// Statut affiché : possede, souhaite, vendu, tous.
  final String statusFilter;

  /// Tri de l'inventaire : couleur, nom, reference, quantite, manquantes.
  final String inventorySort;

  bool get hasRebrickableKey => rebrickableKey.trim().isNotEmpty;
  bool get hasBricksetKey => bricksetKey.trim().isNotEmpty;

  AppSettings copyWith({
    String? rebrickableKey,
    String? bricksetKey,
    bool? gridView,
    String? sortField,
    bool? sortAscending,
    String? statusFilter,
    String? inventorySort,
  }) => AppSettings(
    rebrickableKey: rebrickableKey ?? this.rebrickableKey,
    bricksetKey: bricksetKey ?? this.bricksetKey,
    gridView: gridView ?? this.gridView,
    sortField: sortField ?? this.sortField,
    sortAscending: sortAscending ?? this.sortAscending,
    statusFilter: statusFilter ?? this.statusFilter,
    inventorySort: inventorySort ?? this.inventorySort,
  );

  Map<String, Object?> toJson() => {
    'rebrickable_key': rebrickableKey,
    'brickset_key': bricksetKey,
    'grid_view': gridView,
    'sort_field': sortField,
    'sort_ascending': sortAscending,
    'status_filter': statusFilter,
    'inventory_sort': inventorySort,
  };

  factory AppSettings.fromJson(Map<String, Object?> json) {
    const d = AppSettings();
    return AppSettings(
      rebrickableKey: json['rebrickable_key'] as String? ?? d.rebrickableKey,
      bricksetKey: json['brickset_key'] as String? ?? d.bricksetKey,
      gridView: json['grid_view'] as bool? ?? d.gridView,
      sortField: json['sort_field'] as String? ?? d.sortField,
      sortAscending: json['sort_ascending'] as bool? ?? d.sortAscending,
      statusFilter: json['status_filter'] as String? ?? d.statusFilter,
      inventorySort: json['inventory_sort'] as String? ?? d.inventorySort,
    );
  }
}

/// Lecture et écriture du fichier de réglages.
class SettingsStore {
  SettingsStore(this.file);

  final File file;

  Future<AppSettings> load() async {
    try {
      if (!await file.exists()) return const AppSettings();
      final json = jsonDecode(await file.readAsString());
      if (json is Map<String, Object?>) return AppSettings.fromJson(json);
    } catch (_) {
      // Fichier illisible : réglages par défaut.
    }
    return const AppSettings();
  }

  Future<void> _queue = Future.value();

  /// Enregistre les réglages. Les enregistrements sont faits l'un après
  /// l'autre (une saisie au clavier en déclenche plusieurs à la suite).
  Future<void> save(AppSettings settings) {
    final next = _queue.then((_) => _write(settings)).catchError((Object _) {});
    _queue = next;
    return next;
  }

  Future<void> _write(AppSettings settings) async {
    final tmp = File('${file.path}.tmp');
    await tmp.writeAsString(
      const JsonEncoder.withIndent('  ').convert(settings.toJson()),
      flush: true,
    );
    await tmp.rename(file.path);
  }
}
