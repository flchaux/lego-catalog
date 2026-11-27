import 'package:material_ui/material_ui.dart';

/// Avancement d'une opération longue.
class ProgressInfo {
  const ProgressInfo(this.message, [this.fraction]);

  final String message;

  /// Entre 0 et 1, ou null si inconnu.
  final double? fraction;
}

/// Affiche une boîte d'attente pendant [task] et renvoie son résultat.
/// La tâche reçoit un [ValueNotifier] pour indiquer son avancement.
Future<T> runWithProgress<T>(
  BuildContext context, {
  required String title,
  required Future<T> Function(ValueNotifier<ProgressInfo> progress) task,
}) async {
  final progress = ValueNotifier(const ProgressInfo('Veuillez patienter…'));
  final navigator = Navigator.of(context, rootNavigator: true);
  var open = true;
  showDialog<void>(
    context: context,
    barrierDismissible: false,
    useRootNavigator: true,
    builder: (context) => PopScope(
      canPop: false,
      child: AlertDialog(
        title: Text(title),
        content: ValueListenableBuilder<ProgressInfo>(
          valueListenable: progress,
          builder: (context, info, _) => Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              LinearProgressIndicator(value: info.fraction),
              const SizedBox(height: 12),
              Text(info.message),
            ],
          ),
        ),
      ),
    ),
  ).whenComplete(() => open = false);
  try {
    return await task(progress);
  } finally {
    if (open) navigator.pop();
    progress.dispose();
  }
}
