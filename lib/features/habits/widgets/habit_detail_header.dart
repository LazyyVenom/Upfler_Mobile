import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/habits/models/habit_enums.dart';
import 'package:upfler_mobile/features/habits/models/habit_template.dart';
import 'package:upfler_mobile/features/habits/utils/habit_icon_helper.dart';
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
    final iconSrc = templateIconUrl(template.iconUrl);
    final unitSuffix = template.unitAbbreviation == null
        ? ''
        : ' (${template.unitAbbreviation})';
    final typeLabel = switch (template.habitType) {
      HabitType.positive => 'Positive',
      HabitType.negative => 'Negative',
      HabitType.neutral => 'Neutral',
    };
    return UiCard(
      size: UiCardSize.lg,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: UiSpace.s4,
        children: [
          Row(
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
                child: iconSrc == null
                    ? FaIcon(
                        FontAwesomeIcons.leaf,
                        size: UiIconSize.xl,
                        color: ui.accent,
                      )
                    : Image.network(
                        iconSrc,
                        width: 40,
                        height: 40,
                        fit: BoxFit.contain,
                        errorBuilder: (_, _, _) => FaIcon(
                          FontAwesomeIcons.leaf,
                          size: UiIconSize.xl,
                          color: ui.accent,
                        ),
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
                          label: '$typeLabel Habit',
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
                            text: '${template.unitName}$unitSuffix',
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
          Row(
            spacing: UiSpace.s2,
            children: [
              Expanded(
                child: _DetailTile(
                  icon: FontAwesomeIcons.layerGroup,
                  label: 'Category',
                  value: template.categoryName,
                ),
              ),
              Expanded(
                child: _DetailTile(
                  icon: FontAwesomeIcons.ruler,
                  label: 'Unit of Measure',
                  value: '${template.unitName}$unitSuffix',
                ),
              ),
              Expanded(
                child: _DetailTile(
                  icon: FontAwesomeIcons.shieldHalved,
                  label: 'Habit Type',
                  value: typeLabel,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DetailTile extends StatelessWidget {
  const _DetailTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  final FaIconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Container(
      padding: const EdgeInsets.all(UiSpace.s3),
      decoration: BoxDecoration(
        color: ui.surfaceRaised,
        borderRadius: UiRadius.brXl,
        border: Border.all(color: ui.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: UiSpace.s1_5,
        children: [
          Row(
            spacing: UiSpace.s1_5,
            children: [
              FaIcon(icon, size: UiIconSize.xs, color: ui.accent),
              Expanded(
                child: UiText(
                  label,
                  size: UiTextSize.s11,
                  color: ui.textMuted,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          UiText(
            value,
            size: UiTextSize.sm,
            weight: UiWeight.semibold,
            color: ui.text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
