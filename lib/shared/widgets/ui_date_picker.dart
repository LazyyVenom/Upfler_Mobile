import 'dart:math' as math;

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../theme/ui.dart';
import 'ui_pressable.dart';
import 'ui_text.dart';

const double _wheelHeight = 216;

DateTime _dateOnly(DateTime value) =>
    DateTime(value.year, value.month, value.day);

Future<DateTime?> showUiDatePicker(
  BuildContext context, {
  DateTime? initial,
  DateTime? first,
  DateTime? last,
  bool allowClear = false,
  VoidCallback? onClear,
}) {
  final firstDate = _dateOnly(first ?? DateTime(2000));
  final lastDate = _dateOnly(last ?? DateTime(2100));
  var initialDate = _dateOnly(initial ?? DateTime.now());
  if (initialDate.isBefore(firstDate)) initialDate = firstDate;
  if (initialDate.isAfter(lastDate)) initialDate = lastDate;
  if (Theme.of(context).platform == TargetPlatform.iOS) {
    return _showWheel(
      context,
      initial: initialDate,
      first: firstDate,
      last: lastDate,
      allowClear: allowClear,
      onClear: onClear,
    );
  }
  return showDatePicker(
    context: context,
    initialDate: initialDate,
    firstDate: firstDate,
    lastDate: lastDate,
  ).then((picked) => picked == null ? null : _dateOnly(picked));
}

Future<DateTime?> _showWheel(
  BuildContext context, {
  required DateTime initial,
  required DateTime first,
  required DateTime last,
  required bool allowClear,
  VoidCallback? onClear,
}) {
  final ui = context.ui;
  return showModalBottomSheet<DateTime>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    backgroundColor: ui.surface,
    barrierColor: ui.scrim,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(UiRadius.xl2)),
    ),
    builder: (sheetContext) => _WheelSheet(
      initial: initial,
      first: first,
      last: last,
      allowClear: allowClear,
      onClear: onClear,
    ),
  );
}

class _WheelSheet extends StatefulWidget {
  const _WheelSheet({
    required this.initial,
    required this.first,
    required this.last,
    required this.allowClear,
    required this.onClear,
  });

  final DateTime initial;
  final DateTime first;
  final DateTime last;
  final bool allowClear;
  final VoidCallback? onClear;

  @override
  State<_WheelSheet> createState() => _WheelSheetState();
}

class _WheelSheetState extends State<_WheelSheet> {
  late DateTime _value = widget.initial;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return SafeArea(
      top: false,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: UiSpace.s4,
              vertical: UiSpace.s2,
            ),
            child: Row(
              children: [
                _ToolbarButton(
                  label: 'Cancel',
                  color: ui.textMuted,
                  onTap: () => Navigator.of(context).pop(),
                ),
                const Spacer(),
                if (widget.allowClear) ...[
                  _ToolbarButton(
                    label: 'Clear',
                    color: ui.danger,
                    onTap: () {
                      widget.onClear?.call();
                      Navigator.of(context).pop();
                    },
                  ),
                  const SizedBox(width: UiSpace.s2),
                ],
                _ToolbarButton(
                  label: 'Done',
                  color: ui.accent,
                  bold: true,
                  onTap: () => Navigator.of(context).pop(_value),
                ),
              ],
            ),
          ),
          Divider(height: 1, color: ui.border),
          SizedBox(
            height: math.min(
              _wheelHeight,
              MediaQuery.sizeOf(context).height * 0.4,
            ),
            child: CupertinoTheme(
              data: CupertinoThemeData(
                brightness: Theme.of(context).brightness,
                textTheme: CupertinoTextThemeData(
                  dateTimePickerTextStyle: TextStyle(
                    color: ui.text,
                    fontSize: 20,
                  ),
                ),
              ),
              child: CupertinoDatePicker(
                mode: CupertinoDatePickerMode.date,
                initialDateTime: widget.initial,
                minimumDate: widget.first,
                maximumDate: widget.last,
                onDateTimeChanged: (value) => _value = _dateOnly(value),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ToolbarButton extends StatelessWidget {
  const _ToolbarButton({
    required this.label,
    required this.color,
    required this.onTap,
    this.bold = false,
  });

  final String label;
  final Color color;
  final VoidCallback onTap;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    return UiPressable(
      onTap: onTap,
      builder: (context, pressed) => Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: UiSpace.s2,
          vertical: UiSpace.s2,
        ),
        child: Opacity(
          opacity: pressed ? 0.6 : 1,
          child: UiText(
            label,
            size: UiTextSize.base,
            weight: bold ? UiWeight.semibold : UiWeight.normal,
            color: color,
          ),
        ),
      ),
    );
  }
}
