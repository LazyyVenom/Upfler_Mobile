import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/progress/models/multi_habit_analytics.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_stat_tile.dart';

class MultiHabitKpiBar extends StatelessWidget {
  const MultiHabitKpiBar({super.key, required this.data});

  final MultiHabitAnalyticsData data;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Column(
      children: [
        UiStatTile(
          leading: SizedBox.square(
            dimension: 36,
            child: CircularProgressIndicator(
              value: data.overallTodayRate / 100,
              strokeWidth: UiBorder.thick + UiBorder.width,
              strokeCap: StrokeCap.round,
              backgroundColor: ui.surfaceOverlay,
              color: ui.accent,
            ),
          ),
          label: "Today's Routine",
          value:
              '${data.todayCompletedCount}/${data.totalHabitsCount} Habits Completed',
          valueSize: UiTextSize.sm,
          labelSize: UiTextSize.s11,
          tone: UiStatTileTone.surface,
          spacing: UiSpace.s0_5,
        ),
        const SizedBox(height: UiSpace.s3),
        UiStatTile(
          leading: Container(
            width: 36,
            height: 36,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: ui.surfaceOverlay,
              borderRadius: UiRadius.brLg,
              border: Border.all(color: ui.border),
            ),
            child: data.pendingCount > 0
                ? FaIcon(
                    FontAwesomeIcons.circleExclamation,
                    size: UiIconSize.md,
                    color: ui.warning,
                  )
                : FaIcon(
                    FontAwesomeIcons.circleCheck,
                    size: UiIconSize.md,
                    color: ui.success,
                  ),
          ),
          label: 'Pending Today',
          value: data.pendingCount > 0
              ? '${data.pendingCount} Habits Left'
              : 'All Habits Done',
          valueSize: UiTextSize.sm,
          labelSize: UiTextSize.s11,
          tone: UiStatTileTone.surface,
          spacing: UiSpace.s0_5,
        ),
      ],
    );
  }
}
