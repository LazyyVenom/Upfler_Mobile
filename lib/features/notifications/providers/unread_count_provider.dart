import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/notifications/data/notifications_repository.dart';
import 'package:upfler_mobile/shared/utils/clock.dart';

const unreadCountFreshFor = Duration(seconds: 60);

class UnreadCountController extends AsyncNotifier<int> {
  DateTime? _fetchedAt;
  Future<void>? _inFlight;

  @override
  Future<int> build() async {
    final username = ref.watch(currentUsernameProvider);
    _fetchedAt = null;
    _inFlight = null;
    if (username == null) {
      return 0;
    }
    final count = await ref
        .read(notificationsRepositoryProvider)
        .fetchUnreadCount();
    _fetchedAt = _now();
    return count;
  }

  DateTime _now() => ref.read(clockProvider)();

  bool _stillSignedInAs(String? username) =>
      ref.mounted && ref.read(currentUsernameProvider) == username;

  Future<void> refreshIfStale() async {
    final fetchedAt = _fetchedAt;
    if (state.isLoading ||
        _inFlight != null ||
        fetchedAt != null &&
            _now().difference(fetchedAt) < unreadCountFreshFor) {
      return;
    }
    await refresh();
  }

  Future<void> refresh() {
    final pending = _fetch();
    _inFlight = pending;
    return pending.whenComplete(() {
      if (identical(_inFlight, pending)) _inFlight = null;
    });
  }

  Future<void> _fetch() async {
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
      _fetchedAt = _now();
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
