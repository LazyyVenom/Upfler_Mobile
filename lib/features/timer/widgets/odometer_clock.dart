import 'package:flutter/material.dart';
import 'package:upfler_mobile/features/timer/widgets/odometer_digit.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';

class OdometerClock extends StatelessWidget {
  const OdometerClock({super.key, required this.totalSeconds});

  final int totalSeconds;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final safe = totalSeconds < 0 ? 0 : totalSeconds;
    final hours = safe ~/ 3600;
    final minutes = (safe % 3600) ~/ 60;
    final seconds = safe % 60;
    final showHours = hours > 0;
    final groups = <Widget>[
      if (showHours) ...[
        _DigitPair(value: hours),
        _Separator(color: ui.textMuted),
      ],
      _DigitPair(value: minutes),
      _Separator(color: ui.textMuted),
      _DigitPair(value: seconds),
    ];
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 6,
      runSpacing: 8,
      children: groups,
    );
  }
}

class _DigitPair extends StatelessWidget {
  const _DigitPair({required this.value});

  final int value;

  @override
  Widget build(BuildContext context) {
    final tens = (value ~/ 10) % 10;
    final ones = value % 10;
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 6,
      children: [
        OdometerDigit(digit: tens),
        OdometerDigit(digit: ones),
      ],
    );
  }
}

class _Separator extends StatelessWidget {
  const _Separator({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: 10,
      children: [
        Container(
          width: 6,
          height: 6,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        Container(
          width: 6,
          height: 6,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
      ],
    );
  }
}
