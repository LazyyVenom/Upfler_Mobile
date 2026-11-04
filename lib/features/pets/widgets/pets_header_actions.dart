import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class PetsHeaderActions extends StatelessWidget {
  const PetsHeaderActions({super.key, required this.treats});

  final int treats;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Wrap(
      spacing: UiSpace.s2,
      runSpacing: UiSpace.s2,
      children: [
        UiPressable(
          onTap: () => context.push('/you/settings/treasures'),
          builder: (context, pressed) {
            return DecoratedBox(
              decoration: BoxDecoration(
                color: pressed
                    ? ui.accentMuted.withValues(alpha: 0.2)
                    : ui.accentMuted,
                borderRadius: UiRadius.brXl,
                border: Border.all(color: ui.accent.withValues(alpha: 0.3)),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: UiSpace.s3,
                  vertical: UiSpace.s1_5,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: UiSpace.s1_5,
                  children: [
                    FaIcon(
                      FontAwesomeIcons.gem,
                      size: UiIconSize.sm,
                      color: ui.accent,
                    ),
                    UiText(
                      'Treasure Vault',
                      size: UiTextSize.xs,
                      weight: UiWeight.bold,
                      color: ui.accent,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
        DecoratedBox(
          decoration: BoxDecoration(
            color: ui.surfaceRaised,
            borderRadius: UiRadius.brXl,
            border: Border.all(color: ui.border),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: UiSpace.s3,
              vertical: UiSpace.s1_5,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: UiSpace.s1_5,
              children: [
                FaIcon(
                  FontAwesomeIcons.drumstickBite,
                  size: UiIconSize.sm,
                  color: ui.warning,
                ),
                UiText(
                  '$treats Treats Available',
                  size: UiTextSize.xs,
                  weight: UiWeight.bold,
                  color: ui.text,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
