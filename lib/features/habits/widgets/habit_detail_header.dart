import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/habits/models/habit_enums.dart';
import 'package:upfler_mobile/features/habits/models/habit_template.dart';
import 'package:upfler_mobile/features/habits/utils/habit_icon_helper.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_badge.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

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
        spacing: 16,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 14,
            children: [
              Container(
                width: 60,
                height: 60,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: ui.surfaceRaised,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: ui.border, width: 2),
                ),
                child: iconSrc == null
                    ? FaIcon(FontAwesomeIcons.leaf, size: 22, color: ui.accent)
                    : Image.network(
                        iconSrc,
                        width: 40,
                        height: 40,
                        fit: BoxFit.contain,
                        errorBuilder: (_, _, _) => FaIcon(
                          FontAwesomeIcons.leaf,
                          size: 22,
                          color: ui.accent,
                        ),
                      ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 6,
                  children: [
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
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
                    Text(
                      template.name,
                      style: uiTextStyle(
                        context,
                        fontSize: 22,
                        lineHeight: 28,
                        color: ui.text,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text.rich(
                      TextSpan(
                        text: 'Measured in ',
                        children: [
                          TextSpan(
                            text: '${template.unitName}$unitSuffix',
                            style: TextStyle(
                              color: ui.text,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      style: uiTextStyle(
                        context,
                        fontSize: 13,
                        lineHeight: 18,
                        color: ui.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Row(
            spacing: 8,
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
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: ui.surfaceRaised,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: ui.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 6,
        children: [
          Row(
            spacing: 6,
            children: [
              FaIcon(icon, size: 11, color: ui.accent),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: uiTextStyle(
                    context,
                    fontSize: 11,
                    lineHeight: 14,
                    color: ui.textMuted,
                  ),
                ),
              ),
            ],
          ),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: uiTextStyle(
              context,
              fontSize: 13,
              lineHeight: 16,
              color: ui.text,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
