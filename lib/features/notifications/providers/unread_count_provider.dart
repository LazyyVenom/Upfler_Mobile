import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/notifications/data/notifications_repository.dart';

class UnreadCountController extends AsyncNotifier<int> {
  @override
  Future<int> build() async {
    final username = ref.watch(currentUsernameProvider);
    if (username == null) {
      return 0;
    }
    return ref.read(notificationsRepositoryProvider).fetchUnreadCount();
  }

  Future<void> refresh() async {
    if (ref.read(currentUsernameProvider) == null) {
      return;
    }
    try {
      final count = await ref
          .read(notificationsRepositoryProvider)
          .fetchUnreadCount();
      state = AsyncData(count);
    } on Object {
      return;
    }
  }

  void set(int count) => state = AsyncData(count);
}

final unreadCountProvider = AsyncNotifierProvider<UnreadCountController, int>(
  UnreadCountController.new,
);
