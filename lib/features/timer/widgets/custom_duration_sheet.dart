import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_input.dart';
import 'package:upfler_mobile/shared/widgets/ui_sheet.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

const _minMinutes = 1;
const _maxMinutes = 180;
const _presets = [5, 10, 30, 45, 90];

Future<void> showCustomDurationSheet(
  BuildContext context, {
  required int initialMinutes,
  required ValueChanged<int> onSet,
}) {
  return showUiSheet<void>(
    context,
    title: 'Set duration',
    builder: (sheetContext) => _CustomDurationForm(
      initialMinutes: initialMinutes,
      onSet: (minutes) {
        onSet(minutes);
        Navigator.of(sheetContext).pop();
      },
    ),
  );
}

class _CustomDurationForm extends StatefulWidget {
  const _CustomDurationForm({
    required this.initialMinutes,
    required this.onSet,
  });

  final int initialMinutes;
  final ValueChanged<int> onSet;

  @override
  State<_CustomDurationForm> createState() => _CustomDurationFormState();
}

class _CustomDurationFormState extends State<_CustomDurationForm> {
  late final TextEditingController _controller = TextEditingController(
    text: '${widget.initialMinutes}',
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  int? get _value {
    final value = int.tryParse(_controller.text.trim());
    if (value == null || value < _minMinutes || value > _maxMinutes) {
      return null;
    }
    return value;
  }

  void _adjust(int delta) {
    final current = int.tryParse(_controller.text.trim()) ?? 25;
    final next = (current + delta).clamp(_minMinutes, _maxMinutes);
    _controller.text = '$next';
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final value = _value;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: UiSpace.s4,
      children: [
        Row(
          spacing: UiSpace.s3,
          children: [
            UiButton(
              iconOnly: true,
              variant: UiButtonVariant.outline,
              size: UiButtonSize.sm,
              semanticLabel: 'Minus 5 minutes',
              leftIcon: FaIcon(
                FontAwesomeIcons.minus,
                size: UiIconSize.sm,
                color: ui.text,
              ),
              onPressed: () => _adjust(-5),
            ),
            Expanded(
              child: UiInput(
                controller: _controller,
                autofocus: true,
                suffix: UiText(
                  'mins',
                  size: UiTextSize.xs,
                  weight: UiWeight.semibold,
                  color: ui.textMuted,
                ),
                keyboardType: TextInputType.number,
                onChanged: (_) => setState(() {}),
              ),
            ),
            UiButton(
              iconOnly: true,
              variant: UiButtonVariant.outline,
              size: UiButtonSize.sm,
              semanticLabel: 'Plus 5 minutes',
              leftIcon: FaIcon(
                FontAwesomeIcons.plus,
                size: UiIconSize.sm,
                color: ui.text,
              ),
              onPressed: () => _adjust(5),
            ),
          ],
        ),
        Wrap(
          spacing: UiSpace.s2,
          runSpacing: UiSpace.s2,
          children: [
            for (final preset in _presets)
              UiButton(
                label: '${preset}m',
                size: UiButtonSize.xs,
                variant: value == preset
                    ? UiButtonVariant.accent
                    : UiButtonVariant.outline,
                onPressed: () {
                  _controller.text = '$preset';
                  setState(() {});
                },
              ),
          ],
        ),
        UiButton(
          label: 'Set',
          fullWidth: true,
          onPressed: value == null ? null : () => widget.onSet(value),
        ),
      ],
    );
  }
}
