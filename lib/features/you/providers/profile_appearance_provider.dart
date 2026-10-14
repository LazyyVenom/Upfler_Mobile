import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/profile/models/user_me.dart';
import 'package:upfler_mobile/shared/theme/accents.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';

void applyProfileAppearance(ThemeController controller, UserMe user) {
  final accent = accentFromName(user.accentColor);
  if (accent != null) {
    controller.setAccent(accent);
  }
  switch (user.theme) {
    case 'light':
      controller.setMode(ThemeMode.light);
    case 'dark':
      controller.setMode(ThemeMode.dark);
  }
}

final profileAppearanceSyncProvider = Provider<void>((ref) {
  void hydrate() {
    final user = ref.read(currentUserProvider);
    if (user == null) {
      return;
    }
    applyProfileAppearance(ref.read(themeControllerProvider.notifier), user);
  }

  ref.listen<String?>(currentUsernameProvider, (previous, next) {
    if (next != null) {
      hydrate();
    }
  });
  if (ref.read(currentUsernameProvider) != null) {
    Future.microtask(() {
      if (ref.mounted) {
        hydrate();
      }
    });
  }
});
