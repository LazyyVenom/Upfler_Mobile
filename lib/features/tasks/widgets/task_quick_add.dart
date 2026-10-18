import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/core/models/publishing_type.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/tasks/models/task.dart';
import 'package:upfler_mobile/features/tasks/providers/tasks_provider.dart';
import 'package:upfler_mobile/features/tasks/utils/task_dates.dart';
import 'package:upfler_mobile/features/tasks/widgets/task_sheet.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/utils/dates.dart';
import 'package:upfler_mobile/shared/widgets/ui_badge.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_input.dart';
import 'package:upfler_mobile/shared/widgets/ui_menu.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_sheet.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';
import 'package:upfler_mobile/shared/utils/clock.dart';

class TaskQuickAdd extends ConsumerStatefulWidget {
  const TaskQuickAdd({super.key});

  @override
  ConsumerState<TaskQuickAdd> createState() => _TaskQuickAddState();
}

class _TaskQuickAddState extends ConsumerState<TaskQuickAdd> {
  final TextEditingController _title = TextEditingController();
  String? _dueKey;
  PublishingType _publishing = PublishingType.private;
  bool _submitting = false;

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
    final timeZone = ref.read(profileTimeZoneProvider);
    final key = _dueKey;
    setState(() => _submitting = true);
    try {
      await ref
          .read(tasksProvider.notifier)
          .create(
            TaskCreate(
              title: title,
              endTime: key == null ? null : endOfDayInTimeZone(key, timeZone),
              publishingType: _publishing,
            ),
          );
      if (!mounted) {
        return;
      }
      setState(() {
        _title.clear();
        _dueKey = null;
        _publishing = PublishingType.private;
      });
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

  void _setDue(String? key) {
    setState(() => _dueKey = key);
  }

  Future<void> _openDueOptions() async {
    final timeZone = ref.read(profileTimeZoneProvider);
    final today = todayKey(timeZone, now: ref.read(clockProvider)());
    await showUiSheet<void>(
      context,
      title: 'Quick Due Date',
      builder: (sheetContext) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: UiSpace.s1,
        children: [
          UiMenuRow(
            label: 'Today',
            onTap: () {
              _setDue(today);
              Navigator.of(sheetContext).pop();
            },
          ),
          UiMenuRow(
            label: 'Tomorrow',
            onTap: () {
              _setDue(shiftDateKey(today, 1));
              Navigator.of(sheetContext).pop();
            },
          ),
          UiMenuRow(
            label: 'Next Week',
            onTap: () {
              _setDue(shiftDateKey(today, 7));
              Navigator.of(sheetContext).pop();
            },
          ),
          if (_dueKey != null)
            UiMenuRow(
              label: 'Remove Date',
              destructive: true,
              onTap: () {
                _setDue(null);
                Navigator.of(sheetContext).pop();
              },
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final timeZone = ref.watch(profileTimeZoneProvider);
    final now = ref.watch(clockProvider)();
    final key = _dueKey;
    final isPublic = _publishing == PublishingType.public;
    final hasTitle = _title.text.trim().isNotEmpty;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: ui.surfaceRaised,
        border: Border.all(color: ui.border),
        borderRadius: UiRadius.brXl2,
      ),
      child: Padding(
        padding: const EdgeInsets.all(UiSpace.s2_5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: UiSpace.s2,
          children: [
            UiInput(
              controller: _title,
              hint: 'What needs to be done?',
              textInputAction: TextInputAction.done,
              onChanged: (_) => setState(() {}),
              onSubmitted: (_) => _submit(),
            ),
            Row(
              spacing: UiSpace.s1_5,
              children: [
                if (key != null)
                  UiPressable(
                    onTap: _openDueOptions,
                    builder: (context, pressed) => UiBadge(
                      label: dueLabelForKey(key, timeZone, now: now),
                      variant: UiBadgeVariant.accentSubtle,
                      icon: const FaIcon(
                        FontAwesomeIcons.calendarDays,
                        size: UiIconSize.xs,
                      ),
                    ),
                  ),
                const Spacer(),
                UiButton(
                  iconOnly: true,
                  size: UiButtonSize.sm,
                  variant: key == null
                      ? UiButtonVariant.outline
                      : UiButtonVariant.accent,
                  semanticLabel: 'Set due date',
                  leftIcon: const FaIcon(
                    FontAwesomeIcons.calendarDays,
                    size: UiIconSize.sm,
                  ),
                  onPressed: _openDueOptions,
                ),
                UiButton(
                  iconOnly: true,
                  size: UiButtonSize.sm,
                  variant: isPublic
                      ? UiButtonVariant.accent
                      : UiButtonVariant.outline,
                  semanticLabel: isPublic
                      ? 'Task Visibility: Public'
                      : 'Task Visibility: Private',
                  leftIcon: FaIcon(
                    isPublic
                        ? FontAwesomeIcons.earthAmericas
                        : FontAwesomeIcons.lock,
                    size: UiIconSize.sm,
                  ),
                  onPressed: () => setState(() {
                    _publishing = isPublic
                        ? PublishingType.private
                        : PublishingType.public;
                  }),
                ),
                if (hasTitle)
                  UiButton(
                    label: 'Add',
                    size: UiButtonSize.sm,
                    loading: _submitting,
                    leftIcon: const FaIcon(
                      FontAwesomeIcons.plus,
                      size: UiIconSize.xs,
                    ),
                    onPressed: _submit,
                  ),
                UiButton(
                  label: 'Options',
                  size: UiButtonSize.sm,
                  variant: UiButtonVariant.outline,
                  leftIcon: FaIcon(
                    FontAwesomeIcons.plus,
                    size: UiIconSize.xs,
                    color: ui.accent,
                  ),
                  onPressed: () => showTaskSheet(context),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
