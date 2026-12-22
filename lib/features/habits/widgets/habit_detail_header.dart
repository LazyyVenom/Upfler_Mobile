import 'package:flutter/material.dart';
import 'package:upfler_mobile/features/habits/utils/habit_format.dart';
import 'package:upfler_mobile/features/habits/models/habit_enums.dart';
import 'package:upfler_mobile/features/habits/models/habit_template.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_icon.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_badge.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class HabitDetailHeader extends StatelessWidget {
  const HabitDetailHeader({super.key, required this.template});

  final HabitTemplate template;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final typeLabel = switch (template.habitType) {
      HabitType.positive => 'Build',
      HabitType.negative => 'Quit',
      HabitType.neutral => 'Track',
    };
    return UiCard(
      size: UiCardSize.lg,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: UiSpace.s3_5,
        children: [
          Container(
            width: 60,
            height: 60,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: ui.surfaceRaised,
              borderRadius: UiRadius.brXl2,
              border: Border.all(color: ui.border, width: UiBorder.thick),
            ),
            child: HabitIcon(
              name: template.name,
              category: template.categoryName,
              size: UiIconSize.xl,
              color: ui.textMuted,
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: UiSpace.s1_5,
              children: [
                Wrap(
                  spacing: UiSpace.s1_5,
                  runSpacing: UiSpace.s1_5,
                  children: [
                    UiBadge(
                      label: template.categoryName.toUpperCase(),
                      variant: UiBadgeVariant.accentSubtle,
                    ),
                    UiBadge(
                      label: '$typeLabel habit',
                      variant: UiBadgeVariant.neutral,
                    ),
                  ],
                ),
                UiText(
                  template.name,
                  size: UiTextSize.xl2,
                  weight: UiWeight.bold,
                  color: ui.text,
                ),
                Text.rich(
                  TextSpan(
                    text: 'Measured in ',
                    style: context.text(UiTextSize.sm, color: ui.textMuted),
                    children: [
                      TextSpan(
                        text: unitDisplay(
                          template.unitName,
                          template.unitAbbreviation,
                        ),
                        style: context.text(
                          UiTextSize.sm,
                          weight: UiWeight.semibold,
                          color: ui.text,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
