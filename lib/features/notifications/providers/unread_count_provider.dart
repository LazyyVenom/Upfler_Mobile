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

  bool _stillSignedInAs(String? username) =>
      ref.mounted && ref.read(currentUsernameProvider) == username;

  Future<void> refresh() async {
    final username = ref.read(currentUsernameProvider);
    if (username == null) {
      return;
    }
    try {
      final count = await ref
          .read(notificationsRepositoryProvider)
          .fetchUnreadCount();
      if (!_stillSignedInAs(username)) {
        return;
      }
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
