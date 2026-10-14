import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/gamification/providers/reward_announcer.dart';
import 'package:upfler_mobile/features/habits/models/habit_enums.dart';
import 'package:upfler_mobile/features/habits/models/habit_log.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';
import 'package:upfler_mobile/features/habits/providers/my_habits_provider.dart';
import 'package:upfler_mobile/features/habits/utils/habit_format.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_log_list.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/utils/dates.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_input.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_sheet.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

const habitLogBackfillDays = 30;

Future<void> showHabitLogSheet(BuildContext context, UserHabit habit) {
  return showUiSheet<void>(
    context,
    title: 'Log: ${habit.name}',
    builder: (_) => HabitLogForm(habit: habit),
  );
}

class HabitLogForm extends ConsumerStatefulWidget {
  const HabitLogForm({super.key, required this.habit});

  final UserHabit habit;

  @override
  ConsumerState<HabitLogForm> createState() => _HabitLogFormState();
}

class _HabitLogFormState extends ConsumerState<HabitLogForm> {
  late final String _today = todayKey(ref.read(profileTimeZoneProvider));
  late final String _earliest = shiftDateKey(_today, -habitLogBackfillDays);
  late String _date = _today;
  late final TextEditingController _value = TextEditingController(
    text: _prefillFor(_today),
  );
  final TextEditingController _note = TextEditingController();
  bool _submitting = false;
  String? _error;

  bool get _isDaily => widget.habit.targetType == TargetType.daily;

  String _prefillFor(String date) {
    return _isDaily && date == _today ? plainAmount(widget.habit.value) : '';
  }

  @override
  void dispose() {
    _value.dispose();
    _note.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.parse(_date),
      firstDate: DateTime.parse(_earliest),
      lastDate: DateTime.parse(_today),
    );
    if (picked == null || !mounted) {
      return;
    }
    final key = dateKey(picked);
    setState(() {
      _date = key;
      _value.text = _prefillFor(key);
    });
  }

  Future<void> _submit() async {
    final value = double.tryParse(_value.text.trim());
    if (value == null) {
      setState(() => _error = 'Please enter a valid number.');
      return;
    }
    final note = _note.text.trim();
    setState(() {
      _error = null;
      _submitting = true;
    });
    try {
      final response = await ref
          .read(myHabitsProvider.notifier)
          .logProgress(
            HabitLogCreate(
              templateId: widget.habit.templateId,
              value: value,
              date: _date,
              logNote: note.isEmpty ? null : note,
              mode: _isDaily ? LogMode.set : LogMode.increment,
            ),
          );
      if (!mounted) {
        return;
      }
      announceRewardsAndSyncXp(context, ref, response.rewards);
      Navigator.of(context).pop();
    } on Object catch (error) {
      if (!mounted || isCancelled(error)) {
        return;
      }
      setState(() => _error = apiErrorMessage(error, 'Failed to log habit.'));
    } finally {
      if (mounted) {
        setState(() => _submitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final habit = widget.habit;
    final unit = unitSuffix(habit.unitAbbreviation);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 14,
      children: [
        UiInput(
          controller: _value,
          label: '${_isDaily ? 'Value' : 'Add'}$unit',
          hint: 'e.g. ${plainAmount(habit.targetValue)}',
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
        ),
        UiInput(
          controller: _note,
          label: 'Note (optional)',
          hint: 'Add a reflection note...',
        ),
        _DateField(
          date: _date,
          isToday: _date == _today,
          onTap: _submitting ? null : _pickDate,
        ),
        if (_error != null)
          Text(
            _error!,
            style: uiTextStyle(
              context,
              fontSize: 12,
              lineHeight: 16,
              color: ui.danger,
            ),
          ),
        HabitLogList(
          templateId: habit.templateId,
          unitAbbreviation: habit.unitAbbreviation,
          date: _date,
        ),
        UiButton(
          label: 'Submit Progress',
          fullWidth: true,
          loading: _submitting,
          onPressed: _submitting ? null : _submit,
        ),
      ],
    );
  }
}

class _DateField extends StatelessWidget {
  const _DateField({
    required this.date,
    required this.isToday,
    required this.onTap,
  });

  final String date;
  final bool isToday;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final label = isToday
        ? 'Today'
        : DateFormat.yMMMd().format(DateTime.parse(date));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 6,
      children: [
        Text(
          'Date',
          style: uiTextStyle(
            context,
            fontSize: 14,
            lineHeight: 20,
            color: ui.textHeading,
            fontWeight: FontWeight.w600,
          ),
        ),
        UiPressable(
          onTap: onTap,
          builder: (context, pressed) => DecoratedBox(
            decoration: BoxDecoration(
              color: pressed ? ui.hover : ui.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: ui.border),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              child: Row(
                spacing: 10,
                children: [
                  FaIcon(
                    FontAwesomeIcons.calendarDays,
                    size: 13,
                    color: ui.textMuted,
                  ),
                  Text(
                    label,
                    style: uiTextStyle(
                      context,
                      fontSize: 14,
                      lineHeight: 20,
                      color: ui.text,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
