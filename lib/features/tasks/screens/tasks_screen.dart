import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/tasks/models/task.dart';
import 'package:upfler_mobile/features/tasks/providers/tasks_provider.dart';
import 'package:upfler_mobile/features/tasks/utils/task_dates.dart';
import 'package:upfler_mobile/features/tasks/widgets/task_item.dart';
import 'package:upfler_mobile/features/tasks/widgets/task_jar.dart';
import 'package:upfler_mobile/features/tasks/widgets/task_quick_add.dart';
import 'package:upfler_mobile/features/tasks/widgets/tasks_overview_card.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_empty_state.dart';
import 'package:upfler_mobile/shared/widgets/ui_tabs.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';
import 'package:upfler_mobile/shared/utils/clock.dart';

enum _TaskFilter { all, today, pending, completed }

const _tabs = [
  (_TaskFilter.all, 'All'),
  (_TaskFilter.today, 'Today'),
  (_TaskFilter.pending, 'Pending'),
  (_TaskFilter.completed, 'Completed'),
];

class TasksScreen extends ConsumerStatefulWidget {
  const TasksScreen({super.key});

  @override
  ConsumerState<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends ConsumerState<TasksScreen> {
  _TaskFilter _filter = _TaskFilter.all;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _refresh();
      }
    });
  }

  Future<void> _refresh() async {
    final controller = ref.read(tasksProvider.notifier);
    await Future.wait([controller.fetch(), controller.fetchStats()]);
  }

  bool _matches(Task task, String timeZone, DateTime now) {
    return switch (_filter) {
      _TaskFilter.all => true,
      _TaskFilter.today => isTodayTask(task, timeZone, now: now),
      _TaskFilter.pending => !task.completed,
      _TaskFilter.completed => task.completed,
    };
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final state = ref.watch(tasksProvider);
    final timeZone = ref.watch(profileTimeZoneProvider);
    final tasks = state.tasks;
    final now = ref.watch(clockProvider)();
    final visible = tasks
        .where((task) => _matches(task, timeZone, now))
        .toList();
    final showEmpty = state.error == null && !(state.loading && tasks.isEmpty);

    return Scaffold(
      backgroundColor: ui.base,
      body: SafeArea(
        child: RefreshIndicator(
          color: ui.accent,
          onRefresh: _refresh,
          child: ListView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: const EdgeInsets.fromLTRB(
              UiSpace.s4,
              UiSpace.s4,
              UiSpace.s4,
              UiSpace.s6,
            ),
            children: [
              const TaskQuickAdd(),
              const SizedBox(height: UiSpace.s4),
              UiTabs(
                variant: UiTabsVariant.underline,
                selectedIndex: _tabs.indexWhere((t) => t.$1 == _filter),
                onChanged: (index) => setState(() => _filter = _tabs[index].$1),
                tabs: [
                  for (final (filter, label) in _tabs)
                    UiTab(
                      label: label,
                      count: switch (filter) {
                        _TaskFilter.all => tasks.length,
                        _TaskFilter.today =>
                          tasks
                              .where((t) => isTodayTask(t, timeZone, now: now))
                              .length,
                        _TaskFilter.pending =>
                          tasks.where((t) => !t.completed).length,
                        _TaskFilter.completed =>
                          tasks.where((t) => t.completed).length,
                      },
                    ),
                ],
              ),
              const SizedBox(height: UiSpace.s4),
              if (state.loading && tasks.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: UiSpace.s6),
                  child: UiText(
                    'Loading tasks...',
                    size: UiTextSize.sm,
                    color: ui.textMuted,
                    align: TextAlign.center,
                  ),
                ),
              if (state.error != null)
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: ui.danger.withValues(alpha: 0.1),
                    border: Border.all(color: ui.danger.withValues(alpha: 0.3)),
                    borderRadius: UiRadius.brXl,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(UiSpace.s3),
                    child: UiText(
                      state.error!,
                      size: UiTextSize.sm,
                      color: ui.danger,
                    ),
                  ),
                ),
              if (visible.isNotEmpty)
                Column(
                  spacing: UiSpace.s2,
                  children: [for (final task in visible) TaskItem(task: task)],
                )
              else if (showEmpty)
                _emptyStateFor(context, _filter),
              const SizedBox(height: UiSpace.s4),
              const TasksOverviewCard(),
              const SizedBox(height: UiSpace.s4),
              const TaskJar(),
            ],
          ),
        ),
      ),
    );
  }
}

UiEmptyState _emptyStateFor(BuildContext context, _TaskFilter filter) {
  final ui = context.ui;
  final (FaIconData icon, Color color, String text) = switch (filter) {
    _TaskFilter.completed => (
      FontAwesomeIcons.circleCheck,
      ui.success,
      'No completed tasks',
    ),
    _TaskFilter.today => (FontAwesomeIcons.sun, ui.warning, 'No tasks today'),
    _TaskFilter.pending => (
      FontAwesomeIcons.listCheck,
      ui.accent,
      'No pending tasks',
    ),
    _TaskFilter.all => (FontAwesomeIcons.listCheck, ui.accent, 'No tasks'),
  };
  return UiEmptyState(
    message: text,
    icon: icon,
    iconColor: color,
    variant: UiEmptyStateVariant.hero,
  );
}
