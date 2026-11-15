import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';
import 'package:upfler_mobile/features/profile/models/public_profile.dart';
import 'package:upfler_mobile/features/profile/widgets/profile_header.dart';
import 'package:upfler_mobile/features/profile/widgets/tabs/habits_tab.dart';
import 'package:upfler_mobile/features/profile/widgets/tabs/profile_tab_list.dart';
import 'package:upfler_mobile/features/progress/models/tracker.dart';
import 'package:upfler_mobile/features/progress/models/tracker_display.dart';
import 'package:upfler_mobile/features/progress/widgets/multi_habit_analytics_section.dart';
import 'package:upfler_mobile/features/progress/widgets/progress_bars_widget.dart';
import 'package:upfler_mobile/features/progress/widgets/series_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_widgets.dart';

List<Tracker> visibleTrackers(PublicProfile profile) => [
  for (final list in profile.progressTrackers.values) ...list,
];

class ProgressTab extends StatelessWidget {
  const ProgressTab({super.key, required this.profile, required this.mine});

  final PublicProfile profile;
  final bool mine;

  @override
  Widget build(BuildContext context) {
    if (mine) {
      return const Padding(
        padding: EdgeInsets.fromLTRB(
          UiSpace.s4,
          UiSpace.s3,
          UiSpace.s4,
          UiSpace.s6,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: UiSpace.s5,
          children: [ProgressBarsWidget(), MultiHabitAnalyticsSection()],
        ),
      );
    }
    final trackers = visibleTrackers(profile);
    final habits = visibleHabits(profile);
    return ProfileTabList(
      children: [
        if (trackers.isEmpty && habits.isEmpty)
          const ProfileTabEmpty(
            message: 'No progress yet',
            description: 'Trackers and habit stats will show up here.',
            icon: FontAwesomeIcons.chartLine,
          ),
        if (habits.isNotEmpty) _HabitStats(habits: habits, profile: profile),
        for (final tracker in trackers)
          _TrackerRow(key: ValueKey(tracker.id), tracker: tracker),
      ],
    );
  }
}

class _HabitStats extends StatelessWidget {
  const _HabitStats({required this.habits, required this.profile});

  final List<UserHabit> habits;
  final PublicProfile profile;

  @override
  Widget build(BuildContext context) {
    final done = habits
        .where((h) => h.targetValue > 0 && h.value >= h.targetValue)
        .length;
    return Row(
      spacing: UiSpace.s2,
      children: [
        Expanded(
          child: UiStatTile(label: 'Habits', value: '${habits.length}'),
        ),
        Expanded(
          child: UiStatTile(label: 'Done', value: '$done/${habits.length}'),
        ),
        Expanded(
          child: UiStatTile(
            label: 'Best streak',
            value: '${bestStreak(profile)}',
          ),
        ),
      ],
    );
  }
}

class _TrackerRow extends StatelessWidget {
  const _TrackerRow({super.key, required this.tracker});

  final Tracker tracker;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final display = tracker.display;
    final color = trackerSeriesColor(ui, tracker.themeKey);
    return UiCard(
      size: UiCardSize.sm,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: UiSpace.s2,
        children: [
          Row(
            spacing: UiSpace.s2,
            children: [
              Expanded(
                child: UiText(
                  tracker.title,
                  size: UiTextSize.sm,
                  weight: UiWeight.semibold,
                  color: ui.textHeading,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              UiText(
                display.percentageDisplay,
                size: UiTextSize.xs,
                weight: UiWeight.bold,
                color: trackerSeriesTextColor(ui, tracker.themeKey),
              ),
            ],
          ),
          Row(
            spacing: UiSpace.s2,
            children: [
              Expanded(
                child: UiProgressCapsule(
                  value: display.percentage,
                  size: UiProgressCapsuleSize.sm,
                  color: color,
                ),
              ),
              UiText(
                display.valueDisplay,
                size: UiTextSize.s11,
                color: ui.textMuted,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
