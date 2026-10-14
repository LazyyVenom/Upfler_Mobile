import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/profile/data/profile_repository.dart';
import 'package:upfler_mobile/features/profile/models/notification_preferences.dart';
import 'package:upfler_mobile/features/profile/models/notification_preferences_update.dart';

class NotificationPreferencesController
    extends AsyncNotifier<NotificationPreferences?> {
  int _requestSeq = 0;

  @override
  Future<NotificationPreferences?> build() async {
    _requestSeq++;
    if (ref.watch(currentUsernameProvider) == null) {
      return null;
    }
    return ref.watch(profileRepositoryProvider).fetchNotificationPreferences();
  }

  Future<void> setSocialAlerts(bool enabled) async {
    final previous = state.value;
    if (previous == null) {
      return;
    }
    final seq = ++_requestSeq;
    state = AsyncData(previous.copyWith(socialAlerts: enabled));
    try {
      final saved = await ref
          .read(profileRepositoryProvider)
          .updateNotificationPreferences(
            NotificationPreferencesUpdate(socialAlerts: enabled),
          );
      if (seq == _requestSeq) {
        state = AsyncData(saved);
      }
    } on Object {
      if (seq == _requestSeq) {
        state = AsyncData(previous);
      }
    }
  }
}

final notificationPreferencesProvider =
    AsyncNotifierProvider<
      NotificationPreferencesController,
      NotificationPreferences?
    >(NotificationPreferencesController.new);
