import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/you/providers/you_actions_provider.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

class ThemeModeToggle extends ConsumerWidget {
  const ThemeModeToggle({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(themeControllerProvider).mode;
    final isDark = mode == ThemeMode.dark;
    return UiButton(
      iconOnly: true,
      variant: UiButtonVariant.outline,
      size: UiButtonSize.sm,
      semanticLabel: isDark ? 'Switch to light mode' : 'Switch to dark mode',
      leftIcon: FaIcon(
        isDark ? FontAwesomeIcons.sun : FontAwesomeIcons.moon,
        size: 14,
      ),
      onPressed: () async {
        final actions = ref.read(youActionsProvider);
        try {
          await actions.setThemeMode(isDark ? ThemeMode.light : ThemeMode.dark);
        } on Object {
          if (context.mounted) {
            UiToast.of(context).push(text: 'Could not save theme');
          }
        }
      },
    );
  }
}
