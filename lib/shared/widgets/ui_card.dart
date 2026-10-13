import 'package:flutter/material.dart';

import '../theme/ui_colors.dart';
import 'ui_pressable.dart';

enum UiCardVariant { standard, completed, highlighted }

enum UiCardSize { sm, md, lg }

class UiCard extends StatelessWidget {
  const UiCard({
    super.key,
    required this.child,
    this.variant = UiCardVariant.standard,
    this.size = UiCardSize.md,
    this.onTap,
  });

  final Widget child;
  final UiCardVariant variant;
  final UiCardSize size;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final padding = _paddingFor(size);

    return SizedBox(
      width: double.infinity,
      child: UiPressable(
        onTap: onTap,
        builder: (context, pressed) {
          final colors = _UiCardColors.of(ui, variant, pressed);
          return AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: padding,
            decoration: BoxDecoration(
              color: colors.background,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: colors.border),
              boxShadow: [
                BoxShadow(
                  color: ui.scrim.withValues(alpha: 0.05),
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: child,
          );
        },
      ),
    );
  }

  static EdgeInsets _paddingFor(UiCardSize size) {
    return switch (size) {
      UiCardSize.sm => const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      UiCardSize.md => const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      UiCardSize.lg => const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
    };
  }
}

class _UiCardColors {
  const _UiCardColors({required this.background, required this.border});

  final Color background;
  final Color border;

  static _UiCardColors of(UiColors ui, UiCardVariant variant, bool pressed) {
    return switch (variant) {
      UiCardVariant.standard => _UiCardColors(
        background: pressed
            ? ui.hover.withValues(alpha: 0.6)
            : ui.surface.withValues(alpha: 0.6),
        border: pressed ? ui.borderBold : ui.border.withValues(alpha: 0.7),
      ),
      UiCardVariant.completed => _UiCardColors(
        background: ui.surface.withValues(alpha: 0.4),
        border: pressed ? ui.borderBold : ui.border.withValues(alpha: 0.6),
      ),
      UiCardVariant.highlighted => _UiCardColors(
        background: ui.accent.withValues(alpha: 0.03),
        border: ui.accent.withValues(alpha: pressed ? 0.5 : 0.35),
      ),
    };
  }
}
