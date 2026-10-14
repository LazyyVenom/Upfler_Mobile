import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';

import 'ui_pressable.dart';

class UiThemeToggle extends ConsumerWidget {
  const UiThemeToggle({super.key, this.onChanged});

  final ValueChanged<ThemeMode>? onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = context.ui;
    final isDark = ref.watch(
      themeControllerProvider.select((s) => s.mode == ThemeMode.dark),
    );
    return Semantics(
      button: true,
      label: isDark ? 'Switch to light mode' : 'Switch to dark mode',
      child: UiPressable(
        onTap: () {
          ref.read(themeControllerProvider.notifier).toggle();
          onChanged?.call(ref.read(themeControllerProvider).mode);
        },
        builder: (context, pressed) => DecoratedBox(
          decoration: BoxDecoration(
            color: pressed ? ui.hover : null,
            borderRadius: UiRadius.brXl,
            border: pressed
                ? Border.all(color: ui.border, width: UiBorder.width)
                : null,
          ),
          child: Padding(
            padding: const EdgeInsets.all(UiSpace.s2),
            child: FaIcon(
              isDark ? FontAwesomeIcons.sun : FontAwesomeIcons.moon,
              size: UiIconSize.lg,
              color: pressed ? ui.text : ui.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}
