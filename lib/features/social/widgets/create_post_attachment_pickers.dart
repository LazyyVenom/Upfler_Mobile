import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/core/analytics/replay_mask.dart';
import 'package:upfler_mobile/features/goals/models/goal.dart';
import 'package:upfler_mobile/features/learnings/models/learning.dart';
import 'package:upfler_mobile/features/learnings/providers/learning_categories_provider.dart';
import 'package:upfler_mobile/features/social/models/attachment_type.dart';
import 'package:upfler_mobile/features/social/models/create_post_request.dart';
import 'package:upfler_mobile/features/social/providers/composer_sources_provider.dart';
import 'package:upfler_mobile/features/tasks/models/task.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/utils/number_format.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_dropdown.dart';
import 'package:upfler_mobile/shared/widgets/ui_input.dart';
import 'package:upfler_mobile/shared/widgets/ui_suggestion_input.dart';
import 'package:upfler_mobile/shared/widgets/ui_tabs.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class DraftAttachment {
  const DraftAttachment({
    required this.request,
    required this.label,
    required this.icon,
    required this.color,
  });

  final CreateAttachmentRequest request;
  final String label;
  final FaIconData icon;
  final Color color;
}

class HabitAttachmentPicker extends ConsumerStatefulWidget {
  const HabitAttachmentPicker({
    super.key,
    required this.onAttach,
    required this.onCancel,
  });

  final ValueChanged<DraftAttachment> onAttach;
  final VoidCallback onCancel;

  @override
  ConsumerState<HabitAttachmentPicker> createState() =>
      _HabitAttachmentPickerState();
}

class _HabitAttachmentPickerState extends ConsumerState<HabitAttachmentPicker> {
  String? _logId;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final options = ref.watch(composerHabitLogsProvider);
    final entries = options.value ?? const <HabitLogOption>[];
    return _PickerPanel(
      title: 'Attach Habit Check-in',
      icon: FontAwesomeIcons.fire,
      iconColor: ui.warning,
      actions: [
        UiButton(
          label: 'Cancel',
          variant: UiButtonVariant.ghost,
          size: UiButtonSize.xs,
          onPressed: widget.onCancel,
        ),
        UiButton(
          label: 'Attach Habit',
          size: UiButtonSize.xs,
          leftIcon: const FaIcon(FontAwesomeIcons.plus, size: UiIconSize.xs),
          onPressed: _logId == null ? null : _attach,
        ),
      ],
      child: UiDropdown<String>(
        options: [
          for (final entry in entries)
            UiDropdownOption(
              value: entry.log.id,
              label:
                  '${entry.habit.name} · ${formatAmount(entry.log.value)} ${entry.habit.unitAbbreviation ?? ''} · ${entry.log.date}',
            ),
        ],
        value: _logId,
        placeholder: options.hasError
            ? 'Could not load logs'
            : options.isLoading
            ? 'Loading...'
            : 'Select log...',
        onChanged: (value) => setState(() => _logId = value),
      ),
    );
  }

  void _attach() {
    final id = _logId;
    final entry = (ref.read(composerHabitLogsProvider).value ?? const [])
        .where((entry) => entry.log.id == id)
        .firstOrNull;
    if (entry == null) return;
    final unit = entry.habit.unitAbbreviation ?? '';
    widget.onAttach(
      DraftAttachment(
        request: CreateAttachmentRequest(
          attachmentType: AttachmentType.habitLog,
          habitLogId: entry.log.id,
        ),
        label: '${entry.habit.name} (${formatAmount(entry.log.value)} $unit)',
        icon: FontAwesomeIcons.fire,
        color: context.ui.warning,
      ),
    );
  }
}

class LearningAttachmentPicker extends ConsumerStatefulWidget {
  const LearningAttachmentPicker({
    super.key,
    required this.onAttach,
    required this.onCancel,
  });

  final ValueChanged<DraftAttachment> onAttach;
  final VoidCallback onCancel;

  @override
  ConsumerState<LearningAttachmentPicker> createState() =>
      _LearningAttachmentPickerState();
}

class _LearningAttachmentPickerState
    extends ConsumerState<LearningAttachmentPicker> {
  final _title = TextEditingController();
  final _category = TextEditingController();
  final _takeaway = TextEditingController();
  int _mode = 0;
  String? _libraryId;

  @override
  void dispose() {
    _title.dispose();
    _category.dispose();
    _takeaway.dispose();
    super.dispose();
  }

  bool get _canAttach {
    if (_mode == 0) {
      return _title.text.trim().isNotEmpty;
    }
    return _libraryId != null;
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final learnings = ref.watch(composerLearningsProvider);
    return _PickerPanel(
      title: 'Attach Key Learning / Principle',
      icon: FontAwesomeIcons.lightbulb,
      iconColor: ui.accent,
      trailing: UiTabs(
        compact: true,
        expand: false,
        tabs: const [
          UiTab(label: 'Create New'),
          UiTab(label: 'From Library'),
        ],
        selectedIndex: _mode,
        onChanged: (index) => setState(() => _mode = index),
      ),
      actions: [
        UiButton(
          label: 'Cancel',
          variant: UiButtonVariant.ghost,
          size: UiButtonSize.xs,
          onPressed: widget.onCancel,
        ),
        UiButton(
          label: 'Attach Learning',
          size: UiButtonSize.xs,
          leftIcon: const FaIcon(FontAwesomeIcons.plus, size: UiIconSize.xs),
          onPressed: _canAttach ? _attach : null,
        ),
      ],
      child: _mode == 0
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: UiSpace.s2,
              children: [
                UiInput(
                  controller: _title,
                  hint: 'Learning Title / Topic',
                  maxLength: 200,
                  onChanged: (_) => setState(() {}),
                ),
                UiSuggestionInput(
                  controller: _category,
                  hint: 'Category (optional)',
                  maxLength: 100,
                  suggestions:
                      ref.watch(learningCategoriesProvider).value ??
                      const <String>[],
                ),
                UiInput(
                  controller: _takeaway,
                  hint: 'Key takeaway or principle (optional)',
                  maxLength: 5000,
                  minLines: 2,
                  maxLines: 4,
                ),
              ],
            )
          : ReplayMask(
              child: UiDropdown<String>(
                options: [
                  for (final learning in learnings.value ?? const <Learning>[])
                    UiDropdownOption(
                      value: learning.id,
                      label: _libraryLabel(learning),
                    ),
                ],
                value: _libraryId,
                placeholder: learnings.isLoading
                    ? 'Loading...'
                    : 'Select saved learning...',
                onChanged: (value) => setState(() => _libraryId = value),
                wrapMenu: (menu) => ReplayMask(child: menu),
              ),
            ),
    );
  }

  void _attach() {
    final ui = context.ui;
    if (_mode == 0) {
      final title = _title.text.trim();
      final takeaway = _takeaway.text.trim();
      final category = _category.text.trim();
      widget.onAttach(
        DraftAttachment(
          request: CreateAttachmentRequest(
            attachmentType: AttachmentType.learning,
            newLearning: NewLearningRequest(
              title: title,
              takeaway: takeaway.isEmpty ? null : takeaway,
              category: category.isEmpty ? null : category,
            ),
          ),
          label: 'Learning: $title',
          icon: FontAwesomeIcons.lightbulb,
          color: ui.accent,
        ),
      );
      return;
    }
    final learning = (ref.read(composerLearningsProvider).value ?? const [])
        .where((learning) => learning.id == _libraryId)
        .firstOrNull;
    if (learning == null) return;
    widget.onAttach(
      DraftAttachment(
        request: CreateAttachmentRequest(
          attachmentType: AttachmentType.learning,
          learningId: learning.id,
        ),
        label: 'Learning: ${learning.title}',
        icon: FontAwesomeIcons.lightbulb,
        color: ui.accent,
      ),
    );
  }
}

String _libraryLabel(Learning learning) {
  final takeaway = learning.takeaway?.trim() ?? '';
  if (takeaway.isEmpty) return learning.title;
  final preview = takeaway.length <= 50
      ? takeaway
      : '${takeaway.substring(0, 50).trimRight()}\u2026';
  return '${learning.title}: $preview';
}

class GoalAttachmentPicker extends ConsumerStatefulWidget {
  const GoalAttachmentPicker({
    super.key,
    required this.onAttach,
    required this.onCancel,
  });

  final ValueChanged<DraftAttachment> onAttach;
  final VoidCallback onCancel;

  @override
  ConsumerState<GoalAttachmentPicker> createState() =>
      _GoalAttachmentPickerState();
}

class _GoalAttachmentPickerState extends ConsumerState<GoalAttachmentPicker> {
  String? _goalId;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final goals = ref.watch(composerGoalsProvider);
    return _PickerPanel(
      title: 'Attach Goal Milestone',
      icon: FontAwesomeIcons.bullseye,
      iconColor: ui.accent,
      actions: [
        UiButton(
          label: 'Cancel',
          variant: UiButtonVariant.ghost,
          size: UiButtonSize.xs,
          onPressed: widget.onCancel,
        ),
        UiButton(
          label: 'Attach Goal',
          size: UiButtonSize.xs,
          leftIcon: const FaIcon(FontAwesomeIcons.plus, size: UiIconSize.xs),
          onPressed: _goalId == null ? null : _attach,
        ),
      ],
      child: UiDropdown<String>(
        options: [
          for (final Goal goal in goals.value ?? const <Goal>[])
            UiDropdownOption(value: goal.id, label: goal.title),
        ],
        value: _goalId,
        placeholder: goals.isLoading
            ? 'Loading...'
            : 'Select from your goals...',
        onChanged: (value) => setState(() => _goalId = value),
      ),
    );
  }

  void _attach() {
    final goal = (ref.read(composerGoalsProvider).value ?? const [])
        .where((goal) => goal.id == _goalId)
        .firstOrNull;
    if (goal == null) return;
    widget.onAttach(
      DraftAttachment(
        request: CreateAttachmentRequest(
          attachmentType: AttachmentType.goal,
          goalId: goal.id,
        ),
        label: 'Goal: ${goal.title}',
        icon: FontAwesomeIcons.bullseye,
        color: context.ui.accent,
      ),
    );
  }
}

class TaskAttachmentPicker extends ConsumerStatefulWidget {
  const TaskAttachmentPicker({
    super.key,
    required this.onAttach,
    required this.onCancel,
  });

  final ValueChanged<DraftAttachment> onAttach;
  final VoidCallback onCancel;

  @override
  ConsumerState<TaskAttachmentPicker> createState() =>
      _TaskAttachmentPickerState();
}

class _TaskAttachmentPickerState extends ConsumerState<TaskAttachmentPicker> {
  String? _taskId;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final tasks = ref.watch(composerTasksProvider);
    return _PickerPanel(
      title: 'Attach Completed Task',
      icon: FontAwesomeIcons.squareCheck,
      iconColor: ui.accent,
      actions: [
        UiButton(
          label: 'Cancel',
          variant: UiButtonVariant.ghost,
          size: UiButtonSize.xs,
          onPressed: widget.onCancel,
        ),
        UiButton(
          label: 'Attach Task',
          size: UiButtonSize.xs,
          leftIcon: const FaIcon(FontAwesomeIcons.plus, size: UiIconSize.xs),
          onPressed: _taskId == null ? null : _attach,
        ),
      ],
      child: UiDropdown<String>(
        options: [
          for (final Task task in tasks.value ?? const <Task>[])
            UiDropdownOption(
              value: task.id,
              label: '${task.completed ? '[Done] ' : ''}${task.title}',
            ),
        ],
        value: _taskId,
        placeholder: tasks.isLoading
            ? 'Loading...'
            : 'Select from your tasks...',
        onChanged: (value) => setState(() => _taskId = value),
      ),
    );
  }

  void _attach() {
    final task = (ref.read(composerTasksProvider).value ?? const [])
        .where((task) => task.id == _taskId)
        .firstOrNull;
    if (task == null) return;
    widget.onAttach(
      DraftAttachment(
        request: CreateAttachmentRequest(
          attachmentType: AttachmentType.task,
          taskId: task.id,
        ),
        label: 'Task: ${task.title}',
        icon: FontAwesomeIcons.squareCheck,
        color: context.ui.accent,
      ),
    );
  }
}

class _PickerPanel extends StatelessWidget {
  const _PickerPanel({
    required this.title,
    required this.icon,
    required this.iconColor,
    required this.child,
    required this.actions,
    this.trailing,
  });

  final String title;
  final FaIconData icon;
  final Color iconColor;
  final Widget child;
  final List<Widget> actions;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Container(
      padding: const EdgeInsets.all(UiSpace.s3_5),
      decoration: BoxDecoration(
        color: ui.surfaceRaised,
        borderRadius: UiRadius.brXl,
        border: Border.all(color: ui.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: UiSpace.s2_5,
        children: [
          Row(
            spacing: UiSpace.s1_5,
            children: [
              FaIcon(icon, size: UiIconSize.sm, color: iconColor),
              Expanded(
                child: UiText(
                  title,
                  size: UiTextSize.sm,
                  weight: UiWeight.semibold,
                  color: ui.textHeading,
                ),
              ),
            ],
          ),
          ?trailing,
          child,
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            spacing: UiSpace.s2,
            children: actions,
          ),
        ],
      ),
    );
  }
}
