import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/tasks/providers/tasks_provider.dart';
import 'package:upfler_mobile/features/tasks/utils/task_dates.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_progress.dart';
import 'package:upfler_mobile/shared/widgets/ui_section_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_stat_tile.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';
import 'package:upfler_mobile/shared/utils/clock.dart';

class TasksOverviewCard extends ConsumerWidget {
  const TasksOverviewCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = context.ui;
    final state = ref.watch(tasksProvider);
    final timeZone = ref.watch(profileTimeZoneProvider);
    final completed = state.completedTotal ?? 0;
    final pending = state.openTotal ?? 0;
    final total = completed + pending;
    final percent = total > 0 ? (completed / total * 100).round() : 0;
    final now = ref.watch(clockProvider)();
    final todayCount = state.tasks
        .where((task) => isTodayTask(task, timeZone, now: now))
        .length;

    return UiSectionCard(
      heading: 'Tasks Overview',
      count: total > 0 ? '$completed/$total' : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: UiSpace.s3,
        children: [
          Row(
            spacing: UiSpace.s2,
            children: [
              Expanded(
                child: UiStatTile(
                  label: 'Pending',
                  icon: FontAwesomeIcons.clock,
                  iconColor: ui.warning,
                  value: '$pending',
                  valueColor: ui.text,
                  padding: const EdgeInsets.all(UiSpace.s2_5),
                ),
              ),
              Expanded(
                child: UiStatTile(
                  label: 'Today',
                  icon: FontAwesomeIcons.calendarDay,
                  iconColor: ui.accent,
                  value: '$todayCount',
                  valueColor: ui.accent,
                  padding: const EdgeInsets.all(UiSpace.s2_5),
                ),
              ),
              Expanded(
                child: UiStatTile(
                  label: 'Done',
                  icon: FontAwesomeIcons.circleCheck,
                  iconColor: ui.success,
                  value: '$completed',
                  valueColor: ui.success,
                  padding: const EdgeInsets.all(UiSpace.s2_5),
                ),
              ),
            ],
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(color: ui.border.withValues(alpha: 0.6)),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.only(top: UiSpace.s1),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: UiSpace.s1_5,
                children: [
                  Row(
                    children: [
                      UiText(
                        'Progress',
                        size: UiTextSize.xs,
                        weight: UiWeight.medium,
                        color: ui.textMuted,
                      ),
                      const Spacer(),
                      UiText(
                        '$percent%',
                        size: UiTextSize.xs,
                        weight: UiWeight.bold,
                        tabular: true,
                      ),
                    ],
                  ),
                  UiProgressCapsule(
                    value: completed,
                    max: total == 0 ? 1 : total,
                    size: UiProgressCapsuleSize.sm,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
