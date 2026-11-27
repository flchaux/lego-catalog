import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import '../data/catalog_database.dart';
import '../data/database.dart';
import '../data/enums.dart';
import '../data/queries.dart';
import '../services/app_paths.dart';
import '../services/collection_actions.dart';
import '../services/download_service.dart';
import '../services/exchange_service.dart';
import '../services/files_service.dart';
import '../services/settings_store.dart';
import 'collection_view.dart';

// =================================================================== socle
// Ces fournisseurs sont remplacés au démarrage (main.dart) par les objets
// réellement ouverts.

final appPathsProvider = Provider<AppPaths>(
  (ref) => throw UnimplementedError('AppPaths non initialisé'),
);

final databaseProvider = Provider<AppDatabase>(
  (ref) => throw UnimplementedError('Base non initialisée'),
);

final catalogDbProvider = Provider<CatalogDatabase>(
  (ref) => throw UnimplementedError('Catalogue non initialisé'),
);

final settingsStoreProvider = Provider<SettingsStore>(
  (ref) => throw UnimplementedError('Réglages non initialisés'),
);

/// Réglages lus au démarrage.
final initialSettingsProvider = Provider<AppSettings>(
  (ref) => const AppSettings(),
);

final httpClientProvider = Provider<http.Client>((ref) {
  final client = http.Client();
  ref.onDispose(client.close);
  return client;
});

final filesServiceProvider = Provider<FilesService>(
  (ref) => FilesService(ref.watch(appPathsProvider)),
);

final exchangeServiceProvider = Provider<ExchangeService>(
  (ref) => ExchangeService(
    db: ref.watch(databaseProvider),
    paths: ref.watch(appPathsProvider),
  ),
);

final collectionActionsProvider = Provider<CollectionActions>(
  (ref) => CollectionActions(ref.watch(databaseProvider)),
);

final downloadServiceProvider = Provider<DownloadService>(
  (ref) => DownloadService(
    db: ref.watch(databaseProvider),
    files: ref.watch(filesServiceProvider),
    client: ref.watch(httpClientProvider),
  ),
);

// ================================================================ réglages

class SettingsNotifier extends Notifier<AppSettings> {
  @override
  AppSettings build() => ref.watch(initialSettingsProvider);

  Future<void> change(AppSettings Function(AppSettings current) update) async {
    state = update(state);
    await ref.read(settingsStoreProvider).save(state);
  }
}

final settingsProvider = NotifierProvider<SettingsNotifier, AppSettings>(
  SettingsNotifier.new,
);

// ================================================================ données

final setsProvider = StreamProvider<List<SetEntry>>(
  (ref) => ref.watch(databaseProvider).watchAllSets(),
);

final copiesProvider = StreamProvider<List<CopyEntry>>(
  (ref) => ref.watch(databaseProvider).watchAllCopies(),
);

final missingTotalsProvider = StreamProvider<Map<String, int>>(
  (ref) => ref.watch(databaseProvider).watchMissingTotals(),
);

/// Première photo de chaque exemplaire.
final firstPhotosProvider = StreamProvider<Map<String, PhotoEntry>>(
  (ref) => ref.watch(databaseProvider).watchAllPhotos().map((photos) {
    final result = <String, PhotoEntry>{};
    for (final p in photos) {
      result.putIfAbsent(p.copyId, () => p);
    }
    return result;
  }),
);

final brandsProvider = StreamProvider<List<BrandEntry>>(
  (ref) => ref.watch(databaseProvider).watchBrands(),
);

final setProvider = StreamProvider.family<SetEntry?, String>(
  (ref, id) => ref.watch(databaseProvider).watchSet(id),
);

final copiesOfSetProvider = StreamProvider.family<List<CopyEntry>, String>(
  (ref, setId) => ref.watch(databaseProvider).watchCopiesOfSet(setId),
);

final copyProvider = StreamProvider.family<CopyEntry?, String>(
  (ref, id) => ref.watch(databaseProvider).watchCopy(id),
);

final photosProvider = StreamProvider.family<List<PhotoEntry>, String>(
  (ref, copyId) => ref.watch(databaseProvider).watchPhotos(copyId),
);

final setAttachmentsProvider =
    StreamProvider.family<List<AttachmentEntry>, String>(
      (ref, setId) => ref.watch(databaseProvider).watchSetAttachments(setId),
    );

final copyAttachmentsProvider =
    StreamProvider.family<List<AttachmentEntry>, String>(
      (ref, copyId) => ref.watch(databaseProvider).watchCopyAttachments(copyId),
    );

final setPartsProvider = StreamProvider.family<List<SetPartEntry>, String>(
  (ref, setId) => ref.watch(databaseProvider).watchSetParts(setId),
);

final missingPartsProvider =
    StreamProvider.family<List<MissingPartEntry>, String>(
      (ref, copyId) => ref.watch(databaseProvider).watchMissingParts(copyId),
    );

// ============================================================ catalogue

/// Nombre de sets du catalogue local et date de sa dernière mise à jour.
final catalogInfoProvider = FutureProvider<({int count, int? updatedAt})>((
  ref,
) async {
  final db = ref.watch(catalogDbProvider);
  final count = await db.setCount();
  final updated = int.tryParse(await db.info('updated_at') ?? '');
  return (count: count, updatedAt: updated);
});

// ================================================================ filtres

class FilterNotifier extends Notifier<CollectionFilter> {
  @override
  CollectionFilter build() => const CollectionFilter();

  void set(CollectionFilter filter) => state = filter;

  void setQuery(String query) => state = state.copyWith(query: query);

  void clearCriteria() => state = CollectionFilter(query: state.query);
}

final filterProvider = NotifierProvider<FilterNotifier, CollectionFilter>(
  FilterNotifier.new,
);

/// Liste affichée : sets filtrés et triés, avec les totaux.
final collectionViewProvider = Provider<AsyncValue<CollectionView>>((ref) {
  final sets = ref.watch(setsProvider);
  final copies = ref.watch(copiesProvider);
  final missing = ref.watch(missingTotalsProvider);
  final photos = ref.watch(firstPhotosProvider);
  final filter = ref.watch(filterProvider);
  final settings = ref.watch(settingsProvider);
  if (sets.hasError) return AsyncError(sets.error!, StackTrace.current);
  if (copies.hasError) return AsyncError(copies.error!, StackTrace.current);
  final setList = sets.value;
  final copyList = copies.value;
  if (setList == null || copyList == null) return const AsyncLoading();
  return AsyncData(
    buildCollectionView(
      sets: setList,
      copies: copyList,
      missingByCopy: missing.value ?? const {},
      firstPhotos: photos.value ?? const {},
      filter: filter,
      status: settings.statusFilter == 'tous'
          ? null
          : CopyStatus.of(settings.statusFilter),
      sortField: settings.sortField,
      ascending: settings.sortAscending,
    ),
  );
});

// ============================================================ sélection

/// Set affiché à droite de la liste (mise en page PC).
class SelectedSetNotifier extends Notifier<String?> {
  @override
  String? build() => null;

  void select(String? id) => state = id;
}

final selectedSetProvider = NotifierProvider<SelectedSetNotifier, String?>(
  SelectedSetNotifier.new,
);

// ======================================================= téléchargements

class DownloadState {
  const DownloadState({
    this.running = false,
    this.status,
    this.pending = const PendingCounts(),
    this.lastMessage,
  });

  final bool running;
  final String? status;
  final PendingCounts pending;
  final String? lastMessage;

  DownloadState copyWith({
    bool? running,
    String? status,
    PendingCounts? pending,
    String? lastMessage,
  }) => DownloadState(
    running: running ?? this.running,
    status: status,
    pending: pending ?? this.pending,
    lastMessage: lastMessage ?? this.lastMessage,
  );
}

class DownloadNotifier extends Notifier<DownloadState> {
  @override
  DownloadState build() => const DownloadState();

  Future<void> refreshPending() async {
    final pending = await ref
        .read(downloadServiceProvider)
        .pending(ref.read(settingsProvider));
    state = state.copyWith(pending: pending, status: state.status);
  }

  /// Télécharge ce qui manque (tous les sets, ou un seul).
  Future<DownloadReport?> run({String? onlySetId}) async {
    if (state.running) return null;
    state = state.copyWith(running: true, status: 'Téléchargements…');
    DownloadReport? report;
    try {
      report = await ref
          .read(downloadServiceProvider)
          .run(
            ref.read(settingsProvider),
            onlySetId: onlySetId,
            onStatus: (s) => state = state.copyWith(running: true, status: s),
          );
      final parts = <String>[];
      if (report.total > 0) {
        parts.add(
          'Téléchargé : ${report.images} image(s), '
          '${report.inventories} inventaire(s), '
          '${report.descriptions} description(s).',
        );
      }
      if (report.offline) {
        parts.add('Pas de connexion : nouvel essai plus tard.');
      }
      parts.addAll(report.problems);
      state = state.copyWith(
        running: false,
        lastMessage: parts.isEmpty ? '' : parts.join(' '),
      );
    } catch (e) {
      state = state.copyWith(running: false, lastMessage: 'Erreur : $e');
    }
    await refreshPending();
    return report;
  }
}

final downloadProvider = NotifierProvider<DownloadNotifier, DownloadState>(
  DownloadNotifier.new,
);

/// Relance automatique des téléchargements en attente toutes les 10 minutes
/// tant que l'application est ouverte.
final downloadTimerProvider = Provider<Timer>((ref) {
  final timer = Timer.periodic(const Duration(minutes: 10), (_) {
    final state = ref.read(downloadProvider);
    if (!state.running && state.pending.total > 0) {
      ref.read(downloadProvider.notifier).run();
    }
  });
  ref.onDispose(timer.cancel);
  return timer;
});
