import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/features/habits/providers/my_habits_provider.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

void undoHabitLogToast(
  UiToast toast,
  MyHabitsNotifier notifier,
  String logId, {
  required String templateId,
}) {
  toast.push(
    text: 'Logged',
    actionLabel: 'Undo',
    duration: const Duration(seconds: 4),
    onAction: () async {
      try {
        await notifier.removeLog(logId, templateId: templateId);
      } on Object catch (error) {
        if (!isCancelled(error)) {
          toast.push(text: apiErrorMessage(error, 'Failed to undo log'));
        }
      }
    },
  );
}
