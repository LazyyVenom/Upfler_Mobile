import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/notifications/data/notifications_repository.dart';
import 'package:upfler_mobile/features/notifications/models/notification_preferences.dart';

class NotificationPreferencesController
    extends AsyncNotifier<NotificationPreferences?> {
  @override
  Future<NotificationPreferences?> build() async {
    if (ref.watch(currentUsernameProvider) == null) {
      return null;
    }
    return ref.read(notificationsRepositoryProvider).getPreferences();
  }

  Future<void> setSocialAlerts(bool value) async {
    final previous = state.value;
    if (previous == null) {
      return;
    }
    state = AsyncData(previous.copyWith(socialAlerts: value));
    try {
      final saved = await ref
          .read(notificationsRepositoryProvider)
          .updatePreferences(socialAlerts: value);
      state = AsyncData(saved);
    } on Object {
      state = AsyncData(previous);
    }
  }
}

final notificationPreferencesProvider =
    AsyncNotifierProvider<
      NotificationPreferencesController,
      NotificationPreferences?
    >(NotificationPreferencesController.new);
