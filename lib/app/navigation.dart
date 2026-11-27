import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../features/set/set_detail_screen.dart';
import 'providers.dart';

/// Largeur à partir de laquelle la fiche s'affiche à côté de la liste.
const double wideBreakpoint = 900;

bool isWide(BuildContext context) =>
    MediaQuery.sizeOf(context).width >= wideBreakpoint;

/// Affiche la fiche d'un set : à droite de la liste sur PC, par-dessus la
/// liste sur téléphone.
void openSet(BuildContext context, WidgetRef ref, String setId) {
  if (isWide(context)) {
    ref.read(selectedSetProvider.notifier).select(setId);
  } else {
    Navigator.of(context, rootNavigator: true).push(
      MaterialPageRoute<void>(builder: (_) => SetDetailScreen(setId: setId)),
    );
  }
}
