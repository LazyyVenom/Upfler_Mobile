import 'package:flutter/material.dart';
import 'package:upfler_mobile/features/timer/widgets/odometer_digit.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';

class OdometerClock extends StatelessWidget {
  const OdometerClock({
    super.key,
    required this.totalSeconds,
    this.reserveHours = false,
  });

  final int totalSeconds;
  final bool reserveHours;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final safe = totalSeconds < 0 ? 0 : totalSeconds;
    final hours = safe ~/ 3600;
    final minutes = (safe % 3600) ~/ 60;
    final seconds = safe % 60;
    final time = <Widget>[
      ..._digits(minutes),
      _Separator(color: ui.textMuted),
      ..._digits(seconds),
    ];
    final visible = _row([
      if (hours > 0) ...[
        ..._digits(hours, pad: false),
        _Separator(color: ui.textMuted),
      ],
      ...time,
    ]);
    if (hours > 0 || !reserveHours) {
      return FittedBox(fit: BoxFit.scaleDown, child: visible);
    }
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Visibility(
            visible: false,
            maintainSize: true,
            maintainAnimation: true,
            maintainState: true,
            child: _row([
              ..._digits(0, pad: false),
              _Separator(color: ui.textMuted),
              ...time,
            ]),
          ),
          visible,
        ],
      ),
    );
  }

  Widget _row(List<Widget> children) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      spacing: 6,
      children: children,
    );
  }

  List<Widget> _digits(int value, {bool pad = true}) {
    final text = pad ? value.toString().padLeft(2, '0') : value.toString();
    return [for (final unit in text.codeUnits) OdometerDigit(digit: unit - 48)];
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
