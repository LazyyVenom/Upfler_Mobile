import 'package:intl/intl.dart';

String formatRelativePostTime(DateTime createdAt, {DateTime? now}) {
  final diff = (now ?? DateTime.now()).difference(createdAt);
  if (diff.inSeconds < 60) return 'Just now';
  if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
  if (diff.inHours < 24) return '${diff.inHours}h ago';
  if (diff.inDays < 7) return '${diff.inDays}d ago';
  return DateFormat.MMMd().format(createdAt.toLocal());
}

String formatExactPostTime(DateTime createdAt) {
  return DateFormat.yMMMd().add_jm().format(createdAt.toLocal());
}
