import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/core/models/publishing_type.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/tasks/models/task.dart';
import 'package:upfler_mobile/features/tasks/providers/tasks_provider.dart';
import 'package:upfler_mobile/features/tasks/utils/task_dates.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/utils/dates.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_input.dart';
import 'package:upfler_mobile/shared/widgets/ui_publishing_toggle.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_sheet.dart';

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
        DateTime.parse(todayKey(ref.read(profileTimeZoneProvider)));
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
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
        const SizedBox(height: 16),
        Text(
          'Due Date',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: ui.text,
          ),
        ),
        const SizedBox(height: 6),
        UiPressable(
          onTap: _pickDate,
          builder: (context, pressed) => DecoratedBox(
            decoration: BoxDecoration(
              color: ui.surfaceRaised,
              border: Border.all(color: ui.border),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              child: Row(
                children: [
                  FaIcon(
                    FontAwesomeIcons.calendarDays,
                    size: 12,
                    color: ui.textMuted,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      key == null
                          ? 'No due date'
                          : dueLabelForKey(key, timeZone),
                      style: TextStyle(
                        fontSize: 12,
                        color: key == null ? ui.textMuted : ui.text,
                      ),
                    ),
                  ),
                  if (key != null)
                    UiPressable(
                      onTap: () => setState(() => _dueKey = null),
                      builder: (context, pressed) => Padding(
                        padding: const EdgeInsets.all(4),
                        child: FaIcon(
                          FontAwesomeIcons.xmark,
                          size: 11,
                          color: ui.textMuted,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Text(
              'Visibility',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: ui.text,
              ),
            ),
            const Spacer(),
            UiPublishingToggle(
              value: _publishing,
              onChanged: (value) => setState(() => _publishing = value),
            ),
          ],
        ),
        if (_error != null) ...[
          const SizedBox(height: 12),
          Text(_error!, style: TextStyle(fontSize: 12, color: ui.danger)),
        ],
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          spacing: 8,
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
