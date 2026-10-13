import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/profile/data/profile_repository.dart';
import 'package:upfler_mobile/features/profile/models/notification_preferences.dart';
import 'package:upfler_mobile/features/profile/models/notification_preferences_update.dart';

class NotificationPreferencesController
    extends AsyncNotifier<NotificationPreferences?> {
  @override
  Future<NotificationPreferences?> build() async {
    if (ref.watch(currentUsernameProvider) == null) {
      return null;
    }
    return ref.read(profileRepositoryProvider).fetchNotificationPreferences();
  }

  Future<void> setSocialAlerts(bool value) async {
    final previous = state.value;
    if (previous == null) {
      return;
    }
    state = AsyncData(previous.copyWith(socialAlerts: value));
    try {
      final saved = await ref
          .read(profileRepositoryProvider)
          .updateNotificationPreferences(
            NotificationPreferencesUpdate(socialAlerts: value),
          );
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
