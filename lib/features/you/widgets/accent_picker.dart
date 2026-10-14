import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/features/you/providers/you_actions_provider.dart';
import 'package:upfler_mobile/shared/theme/accents.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

class AccentPicker extends ConsumerWidget {
  const AccentPicker({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = context.ui;
    final brightness = Theme.of(context).brightness;
    final selected = ref.watch(themeControllerProvider).accent;
    return Semantics(
      label: 'Account accent colour',
      child: Wrap(
        spacing: 10,
        runSpacing: 8,
        children: [
          for (final accent in AccentId.values)
            UiPressable(
              onTap: () async {
                try {
                  await ref.read(youActionsProvider).setAccent(accent);
                } on Object {
                  if (context.mounted) {
                    UiToast.of(context)
                        .push(text: 'Could not save accent color');
                  }
                }
              },
              builder: (context, pressed) {
                final isSelected = accent == selected;
                final color = accent.shade(brightness).value;
                return Semantics(
                  button: true,
                  selected: isSelected,
                  label: accent.label,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    width: 22,
                    height: 22,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isSelected ? ui.text : color,
                        width: 2,
                      ),
                    ),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}
