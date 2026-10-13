import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/tasks/providers/tasks_provider.dart';
import 'package:upfler_mobile/features/tasks/utils/task_dates.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_progress.dart';
import 'package:upfler_mobile/shared/widgets/ui_section_card.dart';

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
    final todayCount = state.tasks
        .where((task) => isTodayTask(task, timeZone))
        .length;

    return UiSectionCard(
      heading: 'Tasks Overview',
      count: total > 0 ? '$completed/$total' : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12,
        children: [
          Row(
            spacing: 8,
            children: [
              _StatTile(
                label: 'Pending',
                icon: FontAwesomeIcons.clock,
                iconColor: ui.warning,
                value: pending,
                valueColor: ui.text,
              ),
              _StatTile(
                label: 'Today',
                icon: FontAwesomeIcons.calendarDay,
                iconColor: ui.accent,
                value: todayCount,
                valueColor: ui.accent,
              ),
              _StatTile(
                label: 'Done',
                icon: FontAwesomeIcons.circleCheck,
                iconColor: ui.success,
                value: completed,
                valueColor: ui.success,
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 6,
            children: [
              Row(
                children: [
                  Text(
                    'Progress',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: ui.textMuted,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '$percent%',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: ui.text,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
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
        ],
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.label,
    required this.icon,
    required this.iconColor,
    required this.value,
    required this.valueColor,
  });

  final String label;
  final FaIconData icon;
  final Color iconColor;
  final int value;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Expanded(
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: ui.surface,
          border: Border.all(color: ui.border),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 2,
            children: [
              Row(
                spacing: 6,
                children: [
                  FaIcon(icon, size: 10, color: iconColor),
                  Flexible(
                    child: Text(
                      label,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: ui.textMuted,
                      ),
                    ),
                  ),
                ],
              ),
              Text(
                '$value',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: valueColor,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
