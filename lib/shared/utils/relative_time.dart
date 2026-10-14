import 'package:intl/intl.dart';
import 'package:upfler_mobile/shared/utils/dates.dart';

enum RelativeTimeStyle { focusHistory, feedPost, notification, customProgress }

String formatRelativeTime(
  DateTime instant, {
  required DateTime now,
  required String timeZone,
  required RelativeTimeStyle style,
}) {
  final seconds = now.difference(instant).inSeconds;
  final minutes = seconds ~/ 60;
  final hours = minutes ~/ 60;
  final days = hours ~/ 24;
  final isNotification = style == RelativeTimeStyle.notification;

  if (seconds < 60) {
    return isNotification ? 'now' : 'Just now';
  }
  if (minutes < 60) {
    return '${minutes}m ago';
  }
  if (hours < 24) {
    return '${hours}h ago';
  }
  if (style == RelativeTimeStyle.focusHistory && seconds < 172800) {
    return 'Yesterday';
  }
  final hasDayLadder = style != RelativeTimeStyle.customProgress;
  if (hasDayLadder && days < 7) {
    return '${days}d ago';
  }
  final local = inTimeZone(instant, timeZone);
  return isNotification
      ? DateFormat.yMd().format(local)
      : DateFormat.MMMd().format(local);
}
