import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';
import 'package:upfler_mobile/features/learnings/models/learning.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_badge.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class LearningCard extends StatelessWidget {
  const LearningCard({
    super.key,
    required this.item,
    required this.onEdit,
    required this.onDelete,
  });

  final Learning item;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final category = item.category;
    return UiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Wrap(
                  spacing: UiSpace.s2,
                  runSpacing: UiSpace.s1,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    UiText(
                      item.title,
                      size: UiTextSize.sm,
                      weight: UiWeight.semibold,
                      color: ui.textHeading,
                    ),
                    if (category != null && category.isNotEmpty)
                      UiBadge(label: '#$category', size: UiBadgeSize.xs),
                  ],
                ),
              ),
              UiPressable(
                onTap: onEdit,
                builder: (context, _) => Padding(
                  padding: const EdgeInsets.all(UiSpace.s1_5),
                  child: FaIcon(
                    FontAwesomeIcons.penToSquare,
                    size: 13,
                    color: ui.textMuted,
                  ),
                ),
              ),
              UiPressable(
                onTap: onDelete,
                builder: (context, _) => Padding(
                  padding: const EdgeInsets.all(UiSpace.s1_5),
                  child: FaIcon(
                    FontAwesomeIcons.trash,
                    size: UiIconSize.sm,
                    color: ui.textMuted,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: UiSpace.s2),
          Container(
            padding: const EdgeInsets.only(left: UiSpace.s3),
            decoration: BoxDecoration(
              border: Border(
                left: BorderSide(color: ui.borderBold, width: UiBorder.thick),
              ),
            ),
            child: UiText(
              '"${item.takeaway}"',
              size: UiTextSize.xs,
              italic: true,
              color: ui.textSecondary,
            ),
          ),
          const SizedBox(height: UiSpace.s2),
          UiText(
            'Saved ${DateFormat('MMM d, y').format(item.createdAt.toLocal())}',
            size: UiTextSize.s11,
            color: ui.textFaded,
          ),
        ],
      ),
    );
  }
}
