import 'package:intl/intl.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:upfler_mobile/features/tasks/models/task.dart';
import 'package:upfler_mobile/shared/utils/dates.dart';

class DueDateStatus {
  const DueDateStatus({
    required this.label,
    required this.isOverdue,
    required this.isToday,
    required this.isCompleted,
  });

  final String label;
  final bool isOverdue;
  final bool isToday;
  final bool isCompleted;
}

int dueDayOffset(DateTime due, String timeZone, {DateTime? now}) {
  return daysBetweenKeys(
    dateKeyInTimeZone(now ?? DateTime.now(), timeZone),
    dateKeyInTimeZone(due, timeZone),
  );
}

String _shortDate(DateTime due, String timeZone) {
  final local = tz.TZDateTime.from(due, resolveTimeZone(timeZone));
  return DateFormat('MMM d').format(local);
}

DueDateStatus? getDueDateStatus(
  DateTime? endTime,
  bool isCompleted,
  String timeZone, {
  DateTime? now,
}) {
  if (endTime == null) {
    return null;
  }
  final offset = dueDayOffset(endTime, timeZone, now: now);
  final isToday = offset == 0;
  final isTomorrow = offset == 1;
  final isOverdue = !isCompleted && offset < 0;
  final dateLabel = _shortDate(endTime, timeZone);

  if (isCompleted) {
    final label = isToday
        ? 'Today'
        : isTomorrow
        ? 'Tomorrow'
        : dateLabel;
    return DueDateStatus(
      label: label,
      isOverdue: false,
      isToday: false,
      isCompleted: true,
    );
  }

  final label = isToday
      ? 'Today'
      : isTomorrow
      ? 'Tomorrow'
      : isOverdue
      ? 'Overdue ($dateLabel)'
      : dateLabel;
  return DueDateStatus(
    label: label,
    isOverdue: isOverdue,
    isToday: isToday,
    isCompleted: false,
  );
}

bool isTodayTask(Task task, String timeZone, {DateTime? now}) {
  final reference = task.endTime ?? task.createdAt;
  return dueDayOffset(reference, timeZone, now: now) == 0;
}

bool isOverdueTask(Task task, String timeZone, {DateTime? now}) {
  final endTime = task.endTime;
  if (task.completed || endTime == null) {
    return false;
  }
  return dueDayOffset(endTime, timeZone, now: now) < 0;
}

String dueLabelForKey(String key, String timeZone, {DateTime? now}) {
  final offset = daysBetweenKeys(todayKey(timeZone, now: now), key);
  if (offset == 0) {
    return 'Today';
  }
  if (offset == 1) {
    return 'Tomorrow';
  }
  final date = endOfDayInTimeZone(key, timeZone);
  return _shortDate(date, timeZone);
}
