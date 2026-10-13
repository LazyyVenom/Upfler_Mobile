import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/core/models/publishing_type.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/tasks/models/task.dart';
import 'package:upfler_mobile/features/tasks/providers/tasks_provider.dart';
import 'package:upfler_mobile/features/tasks/utils/task_dates.dart';
import 'package:upfler_mobile/features/tasks/widgets/task_list.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_input.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_section_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

bool _isHomeTask(Task task, String timeZone) =>
    isTodayTask(task, timeZone) || isOverdueTask(task, timeZone);

class YourTodaysTasks extends ConsumerStatefulWidget {
  const YourTodaysTasks({super.key});

  @override
  ConsumerState<YourTodaysTasks> createState() => _YourTodaysTasksState();
}

class _YourTodaysTasksState extends ConsumerState<YourTodaysTasks> {
  final TextEditingController _title = TextEditingController();
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ref.read(tasksProvider.notifier).fetch();
      }
    });
  }

  @override
  void dispose() {
    _title.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final title = _title.text.trim();
    if (title.isEmpty || _submitting) {
      return;
    }
    setState(() => _submitting = true);
    try {
      await ref
          .read(tasksProvider.notifier)
          .create(
            TaskCreate(title: title, publishingType: PublishingType.private),
          );
      if (mounted) {
        setState(_title.clear);
      }
    } catch (error) {
      if (mounted) {
        UiToast.of(context)
            .push(text: apiErrorMessage(error, 'Failed to create task'));
      }
    } finally {
      if (mounted) {
        setState(() => _submitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final state = ref.watch(tasksProvider);
    final timeZone = ref.watch(profileTimeZoneProvider);
    final homeTasks = state.tasks
        .where((task) => _isHomeTask(task, timeZone))
        .toList();
    final completed = homeTasks.where((task) => task.completed).length;
    final total = homeTasks.length;

    return UiSectionCard(
      heading: "Today's Tasks",
      count: total > 0 ? '$completed/$total' : null,
      actions: [
        Tooltip(
          message: 'Edit',
          child: UiPressable(
            onTap: () => context.go('/tasks'),
            builder: (context, pressed) => Padding(
              padding: const EdgeInsets.all(4),
              child: FaIcon(
                FontAwesomeIcons.penToSquare,
                size: 12,
                color: ui.textMuted,
              ),
            ),
          ),
        ),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 10,
        children: [
          if (state.loading && state.tasks.isEmpty)
            Text(
              'Loading tasks...',
              style: TextStyle(fontSize: 12, color: ui.textFaded),
            ),
          if (state.error != null)
            Text(
              state.error!,
              style: TextStyle(fontSize: 12, color: ui.danger),
            ),
          if (homeTasks.isNotEmpty)
            TaskList(tasks: homeTasks)
          else if (!state.loading)
            DecoratedBox(
              decoration: BoxDecoration(
                color: ui.surface.withValues(alpha: 0.6),
                border: Border.all(color: ui.border.withValues(alpha: 0.7)),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                child: Row(
                  spacing: 8,
                  children: [
                    FaIcon(
                      FontAwesomeIcons.listCheck,
                      size: 11,
                      color: ui.accent,
                    ),
                    Text(
                      'All clear for today',
                      style: TextStyle(fontSize: 12, color: ui.textMuted),
                    ),
                  ],
                ),
              ),
            ),
          Row(
            spacing: 6,
            children: [
              Expanded(
                child: UiInput(
                  controller: _title,
                  size: UiInputSize.sm,
                  hint: '+ Add a quick task...',
                  textInputAction: TextInputAction.done,
                  onChanged: (_) => setState(() {}),
                  onSubmitted: (_) => _submit(),
                ),
              ),
              if (_title.text.trim().isNotEmpty)
                UiButton(
                  iconOnly: true,
                  size: UiButtonSize.xs,
                  loading: _submitting,
                  semanticLabel: 'Add task',
                  leftIcon: const FaIcon(FontAwesomeIcons.plus, size: 10),
                  onPressed: _submit,
                ),
            ],
          ),
        ],
      ),
    );
  }
}
