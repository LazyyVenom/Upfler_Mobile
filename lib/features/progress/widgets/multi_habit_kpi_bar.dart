import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/progress/models/multi_habit_analytics.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

class MultiHabitKpiBar extends StatelessWidget {
  const MultiHabitKpiBar({super.key, required this.data});

  final MultiHabitAnalyticsData data;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Column(
      children: [
        _KpiTile(
          leading: SizedBox.square(
            dimension: 36,
            child: CircularProgressIndicator(
              value: data.overallTodayRate / 100,
              strokeWidth: 3,
              strokeCap: StrokeCap.round,
              backgroundColor: ui.surfaceOverlay,
              color: ui.accent,
            ),
          ),
          label: "Today's Routine",
          value:
              '${data.todayCompletedCount}/${data.totalHabitsCount} Habits Completed',
        ),
        const SizedBox(height: 12),
        _KpiTile(
          leading: Container(
            width: 36,
            height: 36,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: ui.surfaceOverlay,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: ui.border),
            ),
            child: data.pendingCount > 0
                ? FaIcon(
                    FontAwesomeIcons.circleExclamation,
                    size: 14,
                    color: ui.warning,
                  )
                : FaIcon(
                    FontAwesomeIcons.circleCheck,
                    size: 14,
                    color: ui.success,
                  ),
          ),
          label: 'Pending Today',
          value: data.pendingCount > 0
              ? '${data.pendingCount} Habits Left'
              : 'All Habits Done',
        ),
      ],
    );
  }
}

class _KpiTile extends StatelessWidget {
  const _KpiTile({
    required this.leading,
    required this.label,
    required this.value,
  });

  final Widget leading;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: ui.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: ui.border),
      ),
      child: Row(
        children: [
          leading,
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: uiTextStyle(
                    context,
                    fontSize: 11,
                    lineHeight: 14,
                    color: ui.textMuted,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: uiTextStyle(
                    context,
                    fontSize: 14,
                    lineHeight: 18,
                    color: ui.text,
                    fontWeight: FontWeight.w700,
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
