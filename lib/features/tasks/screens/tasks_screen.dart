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
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_tabs.dart';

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

  bool _matches(Task task, String timeZone) {
    return switch (_filter) {
      _TaskFilter.all => true,
      _TaskFilter.today => isTodayTask(task, timeZone),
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
    final visible = tasks.where((task) => _matches(task, timeZone)).toList();
    final showEmpty = state.error == null && !(state.loading && tasks.isEmpty);

    return Scaffold(
      backgroundColor: ui.base,
      body: SafeArea(
        child: RefreshIndicator(
          color: ui.accent,
          onRefresh: _refresh,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
            children: [
              const TaskQuickAdd(),
              const SizedBox(height: 16),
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
                          tasks.where((t) => isTodayTask(t, timeZone)).length,
                        _TaskFilter.pending =>
                          tasks.where((t) => !t.completed).length,
                        _TaskFilter.completed =>
                          tasks.where((t) => t.completed).length,
                      },
                    ),
                ],
              ),
              const SizedBox(height: 12),
              if (state.loading && tasks.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  child: Text(
                    'Loading tasks...',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 13, color: ui.textMuted),
                  ),
                ),
              if (state.error != null)
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: ui.danger.withValues(alpha: 0.1),
                    border: Border.all(color: ui.danger.withValues(alpha: 0.3)),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text(
                      state.error!,
                      style: TextStyle(fontSize: 13, color: ui.danger),
                    ),
                  ),
                ),
              if (visible.isNotEmpty)
                Column(
                  spacing: 8,
                  children: [for (final task in visible) TaskItem(task: task)],
                )
              else if (showEmpty)
                _EmptyState(filter: _filter),
              const SizedBox(height: 16),
              const TasksOverviewCard(),
              const SizedBox(height: 16),
              const TaskJar(),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.filter});

  final _TaskFilter filter;

  @override
  Widget build(BuildContext context) {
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
    return DecoratedBox(
      decoration: BoxDecoration(
        color: ui.surfaceRaised,
        border: Border.all(color: ui.border),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 16),
        child: Column(
          spacing: 12,
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                color: ui.surface,
                border: Border.all(color: ui.border),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: FaIcon(icon, size: 18, color: color),
              ),
            ),
            Text(
              text,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: ui.text,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
