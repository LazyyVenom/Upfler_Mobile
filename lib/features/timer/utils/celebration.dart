import 'package:upfler_mobile/features/habits/models/user_habit.dart';
import 'package:upfler_mobile/features/timer/models/focus_session.dart';
import 'package:upfler_mobile/features/timer/models/session_celebration.dart';
import 'package:upfler_mobile/shared/utils/number_format.dart';

SessionCelebration? buildCelebration(
  FocusSessionResponse response,
  List<UserHabit> habits,
) {
  if (response.habitLogId == null) {
    return null;
  }
  final habit = habits
      .where((habit) => habit.templateId == response.templateId)
      .firstOrNull;
  if (habit == null) {
    return null;
  }
  final amount = formatAmount(response.loggedValue ?? 0);
  final unit = habit.unitAbbreviation ?? '';
  return SessionCelebration(
    habitName: habit.name,
    formattedAmount: '$amount $unit'.trim(),
    rewards: response.rewards,
  );
}
