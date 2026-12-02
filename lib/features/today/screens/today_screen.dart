import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/habits/providers/my_habits_provider.dart';
import 'package:upfler_mobile/features/habits/screens/habits_screen.dart';
import 'package:upfler_mobile/features/habits/widgets/start_new_habit_row.dart';
import 'package:upfler_mobile/features/pets/providers/pet_quote_provider.dart';
import 'package:upfler_mobile/features/pets/widgets/pet_quote_card.dart';
import 'package:upfler_mobile/features/tasks/widgets/task_sections_list.dart';
import 'package:upfler_mobile/features/tasks/widgets/task_sheet.dart';
import 'package:upfler_mobile/shared/layout/tab_paths.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_app_bar.dart';
import 'package:upfler_mobile/shared/widgets/ui_icon_action.dart';
import 'package:upfler_mobile/shared/widgets/ui_page.dart';
import 'package:upfler_mobile/shared/widgets/ui_segmented_toggle.dart';
import 'package:upfler_mobile/shared/widgets/ui_swipe_tabs.dart';

const taskJarPath = '$todayPath/jar';

enum TodaySegment { habits, tasks }

TodaySegment todaySegmentFrom(String? value) =>
    value == TodaySegment.tasks.name ? TodaySegment.tasks : TodaySegment.habits;

class TodayScreen extends ConsumerStatefulWidget {
  const TodayScreen({
    super.key,
    this.segment = TodaySegment.habits,
    this.openCreate = false,
  });

  final TodaySegment segment;
  final bool openCreate;

  @override
  ConsumerState<TodayScreen> createState() => _TodayScreenState();
}

class _TodayScreenState extends ConsumerState<TodayScreen> {
  late TodaySegment _segment = widget.segment;
  final _drag = ValueNotifier<double>(0);

  @override
  void didUpdateWidget(TodayScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.segment != oldWidget.segment) {
      _segment = widget.segment;
    }
  }

  @override
  void dispose() {
    _drag.dispose();
    super.dispose();
  }

  void _select(TodaySegment segment) {
    if (segment == _segment) return;
    setState(() => _segment = segment);
    context.go(todayTabPath(segment.name));
  }

  Future<void> _refresh() {
    ref.invalidate(petQuoteProvider);
    return switch (_segment) {
      TodaySegment.habits => ref.read(myHabitsProvider.notifier).refresh(),
      TodaySegment.tasks => refreshTasks(ref),
    };
  }

  @override
  Widget build(BuildContext context) {
    final onTasks = _segment == TodaySegment.tasks;
    return UiPage(
      onRefresh: _refresh,
      body: UiSwipeTabs(
        index: _segment.index,
        count: TodaySegment.values.length,
        drag: _drag,
        onChanged: (index) => _select(TodaySegment.values[index]),
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.only(bottom: UiSpace.s8),
          children: [
            UiAppBar(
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
            const PetQuoteCard(
              padding: EdgeInsets.fromLTRB(
                UiSpace.s4,
                0,
                UiSpace.s4,
                UiSpace.s3,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: UiSpace.s4),
              child: UiSegmentedToggle<TodaySegment>(
                options: const [
                  UiSegmentedOption(
                    value: TodaySegment.habits,
                    label: 'Habits',
                  ),
                  UiSegmentedOption(value: TodaySegment.tasks, label: 'Tasks'),
                ],
                activeValue: _segment,
                drag: _drag,
                onChanged: _select,
              ),
            ),
            UiSwipeSlide(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  UiSpace.s4,
                  UiSpace.s4,
                  UiSpace.s4,
                  0,
                ),
                child: switch (_segment) {
                  TodaySegment.habits => HabitsScreen(
                    openCreate: widget.openCreate,
                  ),
                  TodaySegment.tasks => const TaskSectionsList(),
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
