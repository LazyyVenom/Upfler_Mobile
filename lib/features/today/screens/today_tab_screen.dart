import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/habits/screens/habits_screen.dart';
import 'package:upfler_mobile/features/tasks/screens/tasks_screen.dart';
import 'package:upfler_mobile/shared/layout/tab_paths.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_app_bar.dart';
import 'package:upfler_mobile/shared/widgets/ui_page.dart';
import 'package:upfler_mobile/shared/widgets/ui_segmented_toggle.dart';

enum TodaySegment { habits, tasks }

TodaySegment todaySegmentFrom(String? value) =>
    value == TodaySegment.tasks.name ? TodaySegment.tasks : TodaySegment.habits;

class TodayTabScreen extends StatelessWidget {
  const TodayTabScreen({
    super.key,
    this.segment = TodaySegment.habits,
    this.openCreate = false,
  });

  final TodaySegment segment;
  final bool openCreate;

  @override
  Widget build(BuildContext context) {
    return UiPage(
      appBar: const UiAppBar(title: 'Today'),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              UiSpace.s4,
              UiSpace.s1,
              UiSpace.s4,
              0,
            ),
            child: UiSegmentedToggle<TodaySegment>(
              options: const [
                UiSegmentedOption(value: TodaySegment.habits, label: 'Habits'),
                UiSegmentedOption(value: TodaySegment.tasks, label: 'Tasks'),
              ],
              activeValue: segment,
              onChanged: (value) {
                if (value != segment) {
                  context.go(todayTabPath(value.name));
                }
              },
            ),
          ),
          Expanded(
            child: switch (segment) {
              TodaySegment.habits => HabitsScreen(openCreate: openCreate),
              TodaySegment.tasks => const TasksScreen(),
            },
          ),
        ],
      ),
    );
  }
}
