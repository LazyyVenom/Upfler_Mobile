import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/app/router.dart';
import 'package:upfler_mobile/features/you/providers/profile_appearance_provider.dart';
import 'package:upfler_mobile/shared/theme/system_bars.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/widgets/ui_keyboard_dismiss.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

class UpflerApp extends ConsumerWidget {
  const UpflerApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(profileAppearanceSyncProvider);
    final settings = ref.watch(themeControllerProvider);
    return MaterialApp.router(
      title: 'UpFler',
      debugShowCheckedModeBanner: false,
      theme: themeFor(Brightness.light, settings.accent),
      darkTheme: themeFor(Brightness.dark, settings.accent),
      themeMode: settings.mode,
      routerConfig: ref.watch(routerProvider),
      builder: (context, child) => AnnotatedRegion<SystemUiOverlayStyle>(
        value: systemBarsFor(Theme.of(context).brightness),
        child: UiKeyboardDismiss(child: UiToastHost(child: child!)),
      ),
    );
  }
}
