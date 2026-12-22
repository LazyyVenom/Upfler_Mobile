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
    return UiStatTile(
      icon: FontAwesomeIcons.circleCheck,
      iconColor: context.ui.accent,
      label: "Today's routine",
      value: '${data.todayCompletedCount}/${data.totalHabitsCount} done',
      valueSize: UiTextSize.sm,
      padding: const EdgeInsets.symmetric(
        horizontal: UiSpace.s3,
        vertical: UiSpace.s2_5,
      ),
    );
  }
}
