import 'dart:async';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:http/http.dart' as http;

import '../data/database.dart';
import '../data/queries.dart';
import 'brickset_api.dart';
import 'files_service.dart';
import 'rebrickable/rebrickable_api.dart';
import 'settings_store.dart';

/// Téléchargements en attente.
class PendingCounts {
  const PendingCounts({
    this.images = 0,
    this.inventories = 0,
    this.descriptions = 0,
  });

  final int images;
  final int inventories;
  final int descriptions;

  int get total => images + inventories + descriptions;
}

/// Bilan d'une série de téléchargements.
class DownloadReport {
  int images = 0;
  int inventories = 0;
  int descriptions = 0;

  /// Pas de connexion : le reste est remis à plus tard.
  bool offline = false;

  /// Problèmes rencontrés (clé refusée, service indisponible...).
  final List<String> problems = [];

  int get total => images + inventories + descriptions;
}

/// Télécharge, quand l'appareil est connecté, ce qui manque aux fiches :
/// image officielle, inventaire des pièces et nombre de minifigs
/// (Rebrickable), description (Brickset).
class DownloadService {
  DownloadService({
    required this.db,
    required this.files,
    required this.client,
  });

  final AppDatabase db;
  final FilesService files;
  final http.Client client;

  static bool needsImage(SetEntry s) =>
      (s.imagePath == null || s.imagePath!.isEmpty) &&
      (s.imageUrl?.isNotEmpty ?? false);

  static bool needsInventory(SetEntry s) =>
      s.source == 'rebrickable' && !s.inventoryLoaded;

  static bool needsDescription(SetEntry s) =>
      !s.bricksetChecked &&
      (s.description == null || s.description!.trim().isEmpty) &&
      s.brand.toLowerCase() == 'lego' &&
      s.setNumber.trim().isNotEmpty;

  Future<PendingCounts> pending(AppSettings settings) async {
    final sets = await db.allSets();
    return PendingCounts(
      images: sets.where(needsImage).length,
      inventories: settings.hasRebrickableKey
          ? sets.where(needsInventory).length
          : 0,
      descriptions: settings.hasBricksetKey
          ? sets.where(needsDescription).length
          : 0,
    );
  }

  /// Lance les téléchargements en attente (tous les sets, ou un seul).
  Future<DownloadReport> run(
    AppSettings settings, {
    String? onlySetId,
    void Function(String status)? onStatus,
  }) async {
    final report = DownloadReport();
    final sets = onlySetId == null
        ? await db.allSets()
        : [?await db.getSet(onlySetId)];
    RebrickableApi? rebrickable = settings.hasRebrickableKey
        ? RebrickableApi(client: client, apiKey: settings.rebrickableKey)
        : null;
    BricksetApi? brickset = settings.hasBricksetKey
        ? BricksetApi(client: client, apiKey: settings.bricksetKey)
        : null;

    for (final set in sets) {
      final label = set.setNumber.isEmpty ? set.name : set.setNumber;

      // Image officielle.
      if (needsImage(set)) {
        onStatus?.call('Image du set $label');
        final ok = await _step(
          report,
          () async {
            final relative = await files.downloadImage(client, set.imageUrl!);
            await db.updateSet(
              set.id,
              SetsCompanion(imagePath: Value(relative)),
            );
            report.images++;
          },
          onNotFound: () async {
            // Image retirée du site : inutile de réessayer.
            await db.updateSet(
              set.id,
              const SetsCompanion(imageUrl: Value(null)),
            );
          },
        );
        if (!ok) break;
      }

      // Inventaire et nombre de minifigs.
      final api = rebrickable;
      if (api != null && needsInventory(set)) {
        onStatus?.call('Inventaire du set $label');
        final ok = await _step(
          report,
          () async {
            final parts = await api.fetchInventory(set.setNumber);
            await db.replaceInventory(set.id, parts);
            if (set.minifigCount == null) {
              final count = await api.fetchMinifigCount(set.setNumber);
              await db.updateSet(
                set.id,
                SetsCompanion(minifigCount: Value(count)),
              );
            }
            report.inventories++;
          },
          onNotFound: () async {
            // Set inconnu de Rebrickable : pas d'inventaire disponible.
            await db.updateSet(
              set.id,
              const SetsCompanion(inventoryLoaded: Value(true)),
            );
          },
          onInvalidKey: () => rebrickable = null,
        );
        if (!ok) break;
      }

      // Description officielle (Brickset).
      final bs = brickset;
      if (bs != null && needsDescription(set)) {
        onStatus?.call('Description du set $label');
        final ok = await _step(
          report,
          () async {
            final found = await bs.findByNumber(set.setNumber);
            final description = found?.description;
            await db.updateSet(
              set.id,
              SetsCompanion(
                description: description == null
                    ? const Value.absent()
                    : Value(description),
                minifigCount:
                    set.minifigCount == null && found?.minifigs != null
                    ? Value(found!.minifigs)
                    : const Value.absent(),
                bricksetChecked: const Value(true),
              ),
            );
            if (description != null) report.descriptions++;
          },
          onNotFound: () async {
            await db.updateSet(
              set.id,
              const SetsCompanion(bricksetChecked: Value(true)),
            );
          },
          onInvalidKey: () => brickset = null,
        );
        if (!ok) break;
      }
    }
    return report;
  }

  /// Exécute une étape. Renvoie faux s'il faut tout arrêter (hors ligne).
  Future<bool> _step(
    DownloadReport report,
    Future<void> Function() action, {
    Future<void> Function()? onNotFound,
    void Function()? onInvalidKey,
  }) async {
    try {
      await action();
      return true;
    } on ApiException catch (e) {
      if (e.invalidKey) {
        onInvalidKey?.call();
        if (!report.problems.contains(e.message)) {
          report.problems.add(e.message);
        }
      } else if (e.notFound && onNotFound != null) {
        await onNotFound();
      } else if (!report.problems.contains(e.message)) {
        report.problems.add(e.message);
      }
      return true;
    } on SocketException {
      report.offline = true;
      return false;
    } on TimeoutException {
      report.offline = true;
      return false;
    } on http.ClientException {
      report.offline = true;
      return false;
    } on HandshakeException {
      report.offline = true;
      return false;
    }
  }
}
