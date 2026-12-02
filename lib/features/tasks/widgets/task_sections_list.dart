import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/tasks/models/task.dart';
import 'package:upfler_mobile/features/tasks/providers/tasks_provider.dart';
import 'package:upfler_mobile/features/tasks/utils/task_actions.dart';
import 'package:upfler_mobile/features/tasks/utils/task_dates.dart';
import 'package:upfler_mobile/features/tasks/widgets/task_item.dart';
import 'package:upfler_mobile/features/tasks/widgets/task_sheet.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/utils/clock.dart';
import 'package:upfler_mobile/shared/utils/dates.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_empty_state.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_skeletons.dart';
import 'package:upfler_mobile/shared/widgets/ui_swipe_row.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

typedef TaskSections = ({
  List<Task> today,
  List<Task> upcoming,
  List<Task> done,
});

TaskSections sectionTasks(List<Task> tasks, String timeZone, DateTime now) {
  final today = <Task>[];
  final upcoming = <Task>[];
  final done = <Task>[];
  for (final task in tasks) {
    final endTime = task.endTime;
    if (task.completed) {
      done.add(task);
    } else if (endTime == null ||
        dueDayOffset(endTime, timeZone, now: now) <= 0) {
      today.add(task);
    } else {
      upcoming.add(task);
    }
  }
  today.sort((a, b) {
    final aEnd = a.endTime;
    final bEnd = b.endTime;
    if (aEnd != null && bEnd != null) return aEnd.compareTo(bEnd);
    if (aEnd != null) return -1;
    if (bEnd != null) return 1;
    return a.createdAt.compareTo(b.createdAt);
  });
  upcoming.sort((a, b) => a.endTime!.compareTo(b.endTime!));
  done.sort(
    (a, b) =>
        (b.completedAt ?? b.createdAt).compareTo(a.completedAt ?? a.createdAt),
  );
  return (today: today, upcoming: upcoming, done: done);
}

String taskStatsLine(
  List<Task> tasks,
  TaskSections sections,
  String timeZone,
  DateTime now,
) {
  final todayKeyValue = todayKey(timeZone, now: now);
  final weekStart = shiftDateKey(
    todayKeyValue,
    -(inTimeZone(now, timeZone).weekday - 1),
  );
  var doneToday = 0;
  var doneThisWeek = 0;
  for (final task in tasks) {
    final completedAt = task.completedAt;
    if (!task.completed || completedAt == null) continue;
    final key = dateKeyInTimeZone(completedAt, timeZone);
    if (key == todayKeyValue) doneToday++;
    if (daysBetweenKeys(weekStart, key) >= 0 &&
        daysBetweenKeys(key, todayKeyValue) >= 0) {
      doneThisWeek++;
    }
  }
  final todayTotal = sections.today.length + doneToday;
  final todayPart = todayTotal == 0
      ? 'Nothing due today'
      : '$doneToday of $todayTotal done today';
  return '$todayPart · $doneThisWeek this week';
}

Future<void> refreshTasks(WidgetRef ref) async {
  final controller = ref.read(tasksProvider.notifier);
  await Future.wait([controller.fetch(), controller.fetchStats()]);
}

class TaskSectionsList extends ConsumerStatefulWidget {
  const TaskSectionsList({super.key});

  @override
  ConsumerState<TaskSectionsList> createState() => _TaskSectionsListState();
}

class _TaskSectionsListState extends ConsumerState<TaskSectionsList> {
  static const _doneLimit = 20;
  bool _doneExpanded = false;
  bool _showAllDone = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        refreshTasks(ref);
      }
    });
  }

  Widget _row(Task task) {
    return KeyedSubtree(
      key: ValueKey('task-${task.id}'),
      child: Semantics(
        customSemanticsActions: {
          const CustomSemanticsAction(label: 'Delete'): () =>
              deleteTaskWithToast(context, ref, task),
        },
        child: Builder(
          builder: (rowContext) => UiSwipeRow(
            onComplete: task.completed
                ? null
                : () => toggleTaskCompletion(
                    context,
                    ref,
                    task,
                    origin: rowContext,
                  ),
            onDelete: () => deleteTaskWithToast(context, ref, task),
            child: TaskItem(
              task: task,
              onTap: () => showTaskSheet(context, task: task),
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _section(
    String title,
    List<Task> tasks, {
    bool collapsible = false,
  }) {
    if (tasks.isEmpty) return const [];
    final expanded = !collapsible || _doneExpanded;
    final limited = collapsible && !_showAllDone && tasks.length > _doneLimit;
    final visible = limited ? tasks.take(_doneLimit).toList() : tasks;
    return [
      _SectionHeader(
        title: title,
        count: tasks.length,
        expanded: collapsible ? _doneExpanded : null,
        onToggle: collapsible
            ? () => setState(() => _doneExpanded = !_doneExpanded)
            : null,
      ),
      if (expanded) ...[
        for (final task in visible)
          Padding(
            padding: const EdgeInsets.only(bottom: UiSpace.s2),
            child: _row(task),
          ),
        if (limited)
          Padding(
            padding: const EdgeInsets.only(bottom: UiSpace.s2),
            child: UiPressable(
              onTap: () => setState(() => _showAllDone = true),
              builder: (context, pressed) => Semantics(
                button: true,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: UiSpace.s2),
                  child: UiText(
                    'Show all',
                    size: UiTextSize.sm,
                    weight: UiWeight.medium,
                    color: context.ui.accent,
                  ),
                ),
              ),
            ),
          ),
      ],
      const SizedBox(height: UiSpace.s4),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final state = ref.watch(tasksProvider);
    final hidden = ref.watch(pendingTaskDeletesProvider);
    final timeZone = ref.watch(profileTimeZoneProvider);
    final now = ref.watch(clockProvider)();
    final tasks = hidden.isEmpty
        ? state.tasks
        : [
            for (final task in state.tasks)
              if (!hidden.contains(task.id)) task,
          ];
    final sections = sectionTasks(tasks, timeZone, now);
    final loading = state.loading && tasks.isEmpty;
    final empty = tasks.isEmpty && !loading && state.error == null;

    final items = <Widget>[
      if (loading) const UiSkeletonList(rows: 4, rowHeight: 48),
      if (state.error != null)
        Padding(
          padding: const EdgeInsets.only(bottom: UiSpace.s3),
          child: UiEmptyState(
            message: state.error!,
            messageColor: ui.danger,
            variant: UiEmptyStateVariant.compact,
          ),
        ),
      if (empty) _EmptyTasks(onAdd: () => showTaskSheet(context)),
      if (tasks.isNotEmpty) ...[
        UiText(
          taskStatsLine(tasks, sections, timeZone, now),
          size: UiTextSize.xs,
          color: ui.textMuted,
        ),
        const SizedBox(height: UiSpace.s4),
        ..._section('Today', sections.today),
        ..._section('Upcoming', sections.upcoming),
        ..._section('Done', sections.done, collapsible: true),
      ],
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: items,
    );
  }
}

class _EmptyTasks extends StatelessWidget {
  const _EmptyTasks({required this.onAdd});

  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return UiCard(
      key: const Key('tasks-empty'),
      size: UiCardSize.sm,
      child: Row(
        spacing: UiSpace.s3,
        children: [
          Container(
            width: UiSpace.s10,
            height: UiSpace.s10,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: ui.accent.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: FaIcon(
              FontAwesomeIcons.listCheck,
              size: UiIconSize.sm,
              color: ui.accent,
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: UiSpace.s0_5,
              children: [
                UiText(
                  'No tasks yet',
                  size: UiTextSize.sm,
                  weight: UiWeight.semibold,
                  color: ui.textHeading,
                ),
                UiText(
                  'Add a task to plan your day.',
                  size: UiTextSize.xs,
                  color: ui.textMuted,
                ),
              ],
            ),
          ),
          UiButton(
            label: 'Add task',
            size: UiButtonSize.xs,
            leftIcon: const FaIcon(FontAwesomeIcons.plus, size: UiIconSize.xs),
            onPressed: onAdd,
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.count,
    this.expanded,
    this.onToggle,
  });

  final String title;
  final int count;
  final bool? expanded;
  final VoidCallback? onToggle;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final isExpanded = expanded;
    final row = Padding(
      padding: const EdgeInsets.only(bottom: UiSpace.s2),
      child: Row(
        spacing: UiSpace.s2,
        children: [
          UiText(
            title,
            size: UiTextSize.sm,
            weight: UiWeight.semibold,
            color: ui.text,
          ),
          UiText(
            '$count',
            size: UiTextSize.xs,
            color: ui.textMuted,
            tabular: true,
          ),
          const Spacer(),
          if (isExpanded != null)
            FaIcon(
              isExpanded
                  ? FontAwesomeIcons.chevronUp
                  : FontAwesomeIcons.chevronDown,
              size: UiIconSize.xs,
              color: ui.textMuted,
            ),
        ],
      ),
    );
    final toggle = onToggle;
    if (toggle == null || isExpanded == null) {
      return Semantics(header: true, child: row);
    }
    return Semantics(
      header: true,
      button: true,
      expanded: isExpanded,
      child: UiPressable(onTap: toggle, builder: (context, pressed) => row),
    );
  }
}
