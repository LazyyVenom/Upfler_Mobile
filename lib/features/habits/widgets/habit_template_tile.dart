import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/habits/utils/habit_icon_helper.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class HabitTemplateTile extends StatelessWidget {
  const HabitTemplateTile({
    super.key,
    required this.name,
    required this.category,
    required this.onTap,
    this.iconUrl,
  });

  final String name;
  final String category;
  final String? iconUrl;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final url = templateIconUrl(iconUrl);
    final fallback = FaIcon(
      FontAwesomeIcons.leaf,
      size: UiIconSize.sm,
      color: ui.accent,
    );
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
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: ui.surfaceRaised,
              borderRadius: UiRadius.brLg,
              border: Border.all(color: ui.border),
            ),
            child: url == null
                ? fallback
                : Image.network(
                    url,
                    width: 14,
                    height: 14,
                    fit: BoxFit.contain,
                    semanticLabel: name,
                    errorBuilder: (context, error, stackTrace) => fallback,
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
        ],
      ),
    );
  }
}
