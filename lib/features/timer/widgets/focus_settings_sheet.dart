import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/features/timer/models/focus_settings.dart';
import 'package:upfler_mobile/features/timer/providers/focus_sessions_provider.dart';
import 'package:upfler_mobile/features/timer/utils/focus_rules.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_checkbox.dart';
import 'package:upfler_mobile/shared/widgets/ui_input.dart';
import 'package:upfler_mobile/shared/widgets/ui_sheet.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

Future<void> showFocusSettingsSheet(BuildContext context) {
  return showUiSheet<void>(
    context,
    title: 'Timer Settings',
    builder: (_) => const FocusSettingsForm(),
  );
}

class FocusSettingsForm extends ConsumerStatefulWidget {
  const FocusSettingsForm({super.key});

  @override
  ConsumerState<FocusSettingsForm> createState() => _FocusSettingsFormState();
}

class _FocusSettingsFormState extends ConsumerState<FocusSettingsForm> {
  late final FocusSettings _initial =
      ref.read(focusSessionsProvider).settings ?? defaultFocusSettings;
  late final _shortBreak = TextEditingController(
    text: '${_initial.shortBreakMinutes}',
  );
  late final _longBreak = TextEditingController(
    text: '${_initial.longBreakMinutes}',
  );
  late final _interval = TextEditingController(
    text: '${_initial.longBreakInterval}',
  );
  late bool _autoLog = _initial.autoLog;

  @override
  void dispose() {
    _shortBreak.dispose();
    _longBreak.dispose();
    _interval.dispose();
    super.dispose();
  }

  int? _valueOf(TextEditingController controller, int min, int max) {
    final value = int.tryParse(controller.text.trim());
    if (value == null || value < min || value > max) {
      return null;
    }
    return value;
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final shortBreak = _valueOf(_shortBreak, 1, 60);
    final longBreak = _valueOf(_longBreak, 1, 60);
    final interval = _valueOf(_interval, 2, 12);
    final valid = shortBreak != null && longBreak != null && interval != null;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 14,
      children: [
        UiInput(
          controller: _shortBreak,
          label: 'Short break (min)',
          keyboardType: TextInputType.number,
          onChanged: (_) => setState(() {}),
        ),
        UiInput(
          controller: _longBreak,
          label: 'Long break (min)',
          keyboardType: TextInputType.number,
          onChanged: (_) => setState(() {}),
        ),
        UiInput(
          controller: _interval,
          label: 'Sessions per long break',
          keyboardType: TextInputType.number,
          onChanged: (_) => setState(() {}),
        ),
        Row(
          children: [
            Expanded(
              child: Text(
                'Log to attached habit',
                style: uiTextStyle(
                  context,
                  fontSize: 13,
                  lineHeight: 18,
                  color: ui.text,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            UiCheckbox(
              value: _autoLog,
              size: UiCheckboxSize.sm,
              semanticLabel: 'Log to attached habit',
              onChanged: (value) => setState(() => _autoLog = value),
            ),
          ],
        ),
        UiButton(
          label: 'Save',
          fullWidth: true,
          onPressed: valid
              ? () {
                  ref
                      .read(focusSessionsProvider.notifier)
                      .saveSettings(
                        (s) => s.copyWith(
                          shortBreakMinutes: shortBreak,
                          longBreakMinutes: longBreak,
                          longBreakInterval: interval,
                          autoLog: _autoLog,
                        ),
                      );
                  Navigator.of(context).pop();
                }
              : null,
        ),
      ],
    );
  }
}
