import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/habits/screens/habits_screen.dart';
import 'package:upfler_mobile/features/habits/widgets/start_new_habit_row.dart';
import 'package:upfler_mobile/features/pets/widgets/pet_quote_card.dart';
import 'package:upfler_mobile/features/tasks/widgets/task_sections_list.dart';
import 'package:upfler_mobile/features/tasks/widgets/task_sheet.dart';
import 'package:upfler_mobile/shared/layout/tab_paths.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_app_bar.dart';
import 'package:upfler_mobile/shared/widgets/ui_icon_action.dart';
import 'package:upfler_mobile/shared/widgets/ui_page.dart';
import 'package:upfler_mobile/shared/widgets/ui_segmented_toggle.dart';

const taskJarPath = '$todayPath/jar';

enum TodaySegment { habits, tasks }

TodaySegment todaySegmentFrom(String? value) =>
    value == TodaySegment.tasks.name ? TodaySegment.tasks : TodaySegment.habits;

class TodayScreen extends StatelessWidget {
  const TodayScreen({
    super.key,
    this.segment = TodaySegment.habits,
    this.openCreate = false,
  });

  final TodaySegment segment;
  final bool openCreate;

  @override
  Widget build(BuildContext context) {
    final onTasks = segment == TodaySegment.tasks;
    return UiPage(
      appBar: UiAppBar(
        title: 'Today',
        large: true,
        actions: [
          if (onTasks)
            UiIconAction(
              key: const Key('today-jar'),
              icon: FontAwesomeIcons.jar,
              semanticLabel: 'Task Jar',
              onTap: () => context.push(taskJarPath),
            ),
          UiIconAction(
            key: const Key('today-add'),
            icon: FontAwesomeIcons.plus,
            semanticLabel: onTasks ? 'New task' : 'New habit',
            onTap: () => onTasks
                ? showTaskSheet(context)
                : context.push(habitTemplatesPath),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const PetQuoteCard(
            padding: EdgeInsets.fromLTRB(
              UiSpace.s4,
              UiSpace.s1,
              UiSpace.s4,
              UiSpace.s2,
            ),
          ),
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
              TodaySegment.tasks => const TaskSectionsList(),
            },
          ),
        ],
      ),
    );
  }
}
