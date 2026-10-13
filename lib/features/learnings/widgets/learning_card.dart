import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';
import 'package:upfler_mobile/features/learnings/models/learning.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_badge.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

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
                  spacing: 8,
                  runSpacing: 4,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      item.title,
                      style: uiTextStyle(
                        context,
                        fontSize: 15,
                        lineHeight: 20,
                        color: ui.textHeading,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    if (category != null && category.isNotEmpty)
                      UiBadge(label: '#$category', size: UiBadgeSize.xs),
                  ],
                ),
              ),
              UiPressable(
                onTap: onEdit,
                builder: (context, _) => Padding(
                  padding: const EdgeInsets.all(6),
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
                  padding: const EdgeInsets.all(6),
                  child: FaIcon(
                    FontAwesomeIcons.trash,
                    size: 12,
                    color: ui.textMuted,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.only(left: 12),
            decoration: BoxDecoration(
              border: Border(left: BorderSide(color: ui.borderBold, width: 2)),
            ),
            child: Text(
              '"${item.takeaway}"',
              style: uiTextStyle(
                context,
                fontSize: 13,
                lineHeight: 20,
                color: ui.textSecondary,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Saved ${DateFormat('MMM d, y').format(item.createdAt.toLocal())}',
            style: uiTextStyle(
              context,
              fontSize: 11,
              lineHeight: 14,
              color: ui.textFaded,
            ),
          ),
        ],
      ),
    );
  }
}
