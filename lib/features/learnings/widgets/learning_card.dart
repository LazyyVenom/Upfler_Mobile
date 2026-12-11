import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';
import 'package:upfler_mobile/core/analytics/replay_mask.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/learnings/models/learning.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/utils/dates.dart';
import 'package:upfler_mobile/shared/widgets/ui_badge.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_publishing_badge.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';
import 'package:upfler_mobile/shared/utils/text.dart';

class LearningCard extends ConsumerWidget {
  const LearningCard({
    super.key,
    required this.item,
    this.onEdit,
    this.onDelete,
    this.onTap,
    this.showVisibility = false,
  });

  final Learning item;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;
  final VoidCallback? onTap;
  final bool showVisibility;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = context.ui;
    final timeZone = ref.watch(profileTimeZoneProvider);
    final category = item.category;
    final takeaway = nonEmptyText(item.takeaway);
    final card = Container(
      width: double.infinity,
      padding: const EdgeInsets.all(UiSpace.s4),
      decoration: BoxDecoration(
        color: ui.surfaceRaised,
        borderRadius: UiRadius.brXl2,
        border: Border.all(color: ui.border),
        boxShadow: UiShadow.xs2,
      ),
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
              if (showVisibility) UiPublishingBadge(type: item.publishingType),
              if (onEdit != null)
                UiPressable(
                  onTap: onEdit,
                  builder: (context, _) => Padding(
                    padding: const EdgeInsets.all(UiSpace.s1_5),
                    child: FaIcon(
                      FontAwesomeIcons.penToSquare,
                      size: UiIconSize.compact,
                      color: ui.textMuted,
                    ),
                  ),
                ),
              if (onDelete != null)
                UiPressable(
                  onTap: onDelete,
                  builder: (context, _) => Padding(
                    padding: const EdgeInsets.all(UiSpace.s1_5),
                    child: FaIcon(
                      FontAwesomeIcons.trash,
                      size: UiIconSize.compact,
                      color: ui.textMuted,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: UiSpace.s2),
          if (takeaway != null) ...[
            Container(
              padding: const EdgeInsets.only(left: UiSpace.s3),
              decoration: BoxDecoration(
                border: Border(
                  left: BorderSide(color: ui.borderBold, width: UiBorder.thick),
                ),
              ),
              child: ReplayMask(
                child: UiText(
                  '"$takeaway"',
                  size: UiTextSize.xs,
                  italic: true,
                  color: ui.textSecondary,
                ),
              ),
            ),
            const SizedBox(height: UiSpace.s2),
          ],
          UiText(
            'Saved ${DateFormat('MMM d, y').format(inTimeZone(item.createdAt, timeZone))}',
            size: UiTextSize.s11,
            color: ui.textFaded,
          ),
        ],
      ),
    );
    if (onTap == null) return card;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: card,
    );
  }
}
