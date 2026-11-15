import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/core/models/publishing_type.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/tasks/models/task.dart';
import 'package:upfler_mobile/features/tasks/providers/tasks_provider.dart';
import 'package:upfler_mobile/features/tasks/utils/task_dates.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/utils/dates.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_date_picker.dart';
import 'package:upfler_mobile/shared/widgets/ui_input.dart';
import 'package:upfler_mobile/shared/widgets/ui_visibility_toggle.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_sheet.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';
import 'package:upfler_mobile/shared/utils/clock.dart';

Future<void> showTaskSheet(BuildContext context, {Task? task}) {
  return showUiSheet<void>(
    context,
    title: task == null ? 'Add New Task' : 'Edit Task',
    builder: (_) => TaskForm(task: task),
  );
}

class TaskForm extends ConsumerStatefulWidget {
  const TaskForm({super.key, this.task});

  final Task? task;

  @override
  ConsumerState<TaskForm> createState() => _TaskFormState();
}

class _TaskFormState extends ConsumerState<TaskForm> {
  late final TextEditingController _title = TextEditingController(
    text: widget.task?.title ?? '',
  );
  late String? _dueKey = _initialDueKey();
  late PublishingType _publishing =
      widget.task?.publishingType ?? PublishingType.private;
  bool _saving = false;
  String? _error;

  @override
  void dispose() {
    _title.dispose();
    super.dispose();
  }

  String? _initialDueKey() {
    final endTime = widget.task?.endTime;
    if (endTime == null) {
      return null;
    }
    return dateKeyInTimeZone(endTime, ref.read(profileTimeZoneProvider));
  }

  Future<void> _pickDate() async {
    final initial =
        DateTime.tryParse(_dueKey ?? '') ??
        DateTime.parse(
          todayKey(
            ref.read(profileTimeZoneProvider),
            now: ref.read(clockProvider)(),
          ),
        );
    final picked = await showUiDatePicker(
      context,
      initial: initial,
      first: DateTime(2000),
      last: DateTime(2100),
      allowClear: _dueKey != null,
      onClear: () => setState(() => _dueKey = null),
    );
    if (picked == null || !mounted) {
      return;
    }
    setState(() => _dueKey = dateKey(picked));
  }

  Future<void> _submit() async {
    final title = _title.text.trim();
    if (title.isEmpty || _saving) {
      return;
    }
    final timeZone = ref.read(profileTimeZoneProvider);
    final key = _dueKey;
    final endTime = key == null ? null : endOfDayInTimeZone(key, timeZone);
    final controller = ref.read(tasksProvider.notifier);
    final task = widget.task;
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      if (task == null) {
        await controller.create(
          TaskCreate(
            title: title,
            endTime: endTime,
            publishingType: _publishing,
          ),
        );
      } else {
        await controller.update(
          task.id,
          TaskUpdate(
            title: title,
            publishingType: _publishing,
            endTime: endTime,
            clearEndTime: endTime == null,
          ),
        );
      }
      if (mounted) {
        Navigator.of(context).pop();
      }
    } catch (error) {
      if (mounted) {
        setState(() => _error = apiErrorMessage(error, 'Failed to save task'));
      }
    } finally {
      if (mounted) {
        setState(() => _saving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final timeZone = ref.watch(profileTimeZoneProvider);
    final now = ref.watch(clockProvider)();
    final key = _dueKey;
    final isEdit = widget.task != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        UiInput(
          controller: _title,
          label: 'Task Title',
          hint: 'Task title...',
          textInputAction: TextInputAction.done,
          onChanged: (_) => setState(() {}),
          onSubmitted: (_) => _submit(),
        ),
        const SizedBox(height: UiSpace.s4),
        const UiText(
          'Due Date',
          size: UiTextSize.xs,
          weight: UiWeight.semibold,
        ),
        const SizedBox(height: UiSpace.s1_5),
        UiPressable(
          onTap: _pickDate,
          builder: (context, pressed) => DecoratedBox(
            decoration: BoxDecoration(
              color: ui.surfaceRaised,
              border: Border.all(color: ui.border),
              borderRadius: UiRadius.brXl,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: UiSpace.s3_5,
                vertical: UiSpace.s2_5,
              ),
              child: Row(
                children: [
                  FaIcon(
                    FontAwesomeIcons.calendarDays,
                    size: UiIconSize.sm,
                    color: ui.textMuted,
                  ),
                  const SizedBox(width: UiSpace.s2),
                  Expanded(
                    child: UiText(
                      key == null
                          ? 'No due date'
                          : dueLabelForKey(key, timeZone, now: now),
                      size: UiTextSize.xs,
                      color: key == null ? ui.textMuted : ui.text,
                    ),
                  ),
                  if (key != null)
                    UiPressable(
                      onTap: () => setState(() => _dueKey = null),
                      builder: (context, pressed) => Padding(
                        padding: const EdgeInsets.all(UiSpace.s1),
                        child: FaIcon(
                          FontAwesomeIcons.xmark,
                          size: UiIconSize.sm,
                          color: ui.textMuted,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: UiSpace.s4),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: UiSpace.s2,
          children: [
            const UiText(
              'Visibility',
              size: UiTextSize.xs,
              weight: UiWeight.semibold,
            ),
            UiVisibilityToggle(
              value: _publishing,
              onChanged: (value) => setState(() => _publishing = value),
            ),
          ],
        ),
        if (_error != null) ...[
          const SizedBox(height: UiSpace.s3),
          UiText(_error!, size: UiTextSize.xs, color: ui.danger),
        ],
        const SizedBox(height: UiSpace.s4),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          spacing: UiSpace.s2,
          children: [
            UiButton(
              label: 'Cancel',
              variant: UiButtonVariant.outline,
              size: UiButtonSize.sm,
              onPressed: () => Navigator.of(context).pop(),
            ),
            UiButton(
              label: isEdit ? 'Save' : 'Add Task',
              size: UiButtonSize.sm,
              loading: _saving,
              onPressed: _title.text.trim().isEmpty ? null : _submit,
            ),
          ],
        ),
      ],
    );
  }
}
