import 'package:flutter/material.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

enum TimerPillTone { accent, success, neutral }

class TimerPillButton extends StatelessWidget {
  const TimerPillButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.tone = TimerPillTone.accent,
    this.minWidth = 0,
  });

  final String label;
  final VoidCallback? onPressed;
  final Widget? icon;
  final TimerPillTone tone;
  final double minWidth;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final (background, foreground, border) = switch (tone) {
      TimerPillTone.accent => (ui.accent, ui.accentContrast, null),
      TimerPillTone.success => (ui.success, ui.textInverse, null),
      TimerPillTone.neutral => (ui.surface, ui.text, ui.border),
    };
    return Semantics(
      button: true,
      enabled: onPressed != null,
      label: label,
      child: UiPressable(
        onTap: onPressed,
        builder: (context, pressed) {
          return AnimatedScale(
            scale: pressed ? 0.96 : 1,
            duration: const Duration(milliseconds: 120),
            child: Container(
              constraints: BoxConstraints(minWidth: minWidth),
              padding: const EdgeInsets.symmetric(
                horizontal: UiSpace.s10,
                vertical: UiSpace.s3_5,
              ),
              decoration: BoxDecoration(
                color: background,
                borderRadius: UiRadius.brFull,
                border: border == null ? null : Border.all(color: border),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: UiSpace.s2_5,
                children: [
                  ?icon,
                  UiText(
                    label,
                    size: UiTextSize.sm,
                    weight: UiWeight.bold,
                    color: foreground,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
