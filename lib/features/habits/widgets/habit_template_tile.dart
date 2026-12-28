import 'package:flutter/material.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_icon.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class HabitTemplateTile extends StatelessWidget {
  const HabitTemplateTile({
    super.key,
    required this.name,
    required this.category,
    required this.onTap,
    this.trailing,
  });

  final String name;
  final String category;
  final VoidCallback onTap;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return UiCard(
      size: UiCardSize.sm,
      onTap: onTap,
      child: Row(
        spacing: UiSpace.s2_5,
        children: [
          Container(
            width: 26,
            height: 26,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: ui.surfaceRaised,
              borderRadius: UiRadius.brLg,
              border: Border.all(color: ui.border),
            ),
            child: HabitIcon(
              name: name,
              category: category,
              size: UiIconSize.sm,
              color: ui.textMuted,
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UiText(
                  name,
                  size: UiTextSize.xs,
                  weight: UiWeight.semibold,
                  color: ui.text,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                UiText(
                  category,
                  size: UiTextSize.s11,
                  color: ui.textMuted,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}
