import 'dart:math';

import 'package:intl/intl.dart';
import 'package:upfler_mobile/features/progress/models/tracker.dart';
import 'package:upfler_mobile/features/progress/models/unit_position.dart';
import 'package:upfler_mobile/shared/utils/number_format.dart';

enum ColorThemeKey { emerald, amber, rose, indigo, cyan }

ColorThemeKey colorThemeKeyOf(String? value) {
  for (final key in ColorThemeKey.values) {
    if (key.name == value) return key;
  }
  return ColorThemeKey.indigo;
}

String colorThemeLabel(ColorThemeKey key) =>
    key.name[0].toUpperCase() + key.name.substring(1);

class ProgressDisplay {
  const ProgressDisplay({
    required this.valueDisplay,
    required this.percentage,
    required this.percentageDisplay,
  });

  final String valueDisplay;
  final double percentage;
  final String percentageDisplay;
}

ProgressDisplay formatProgressDisplay({
  required double currentValue,
  required double targetValue,
  required String unit,
  required UnitPosition unitPosition,
}) {
  final rawPct = targetValue > 0 ? (currentValue / targetValue) * 100 : 0.0;
  final percentage = min(100.0, (rawPct * 100).roundToDouble() / 100);

  final String valueDisplay;
  if (unit == '₹') {
    valueDisplay =
        '₹${_inrFormat.format(currentValue)} / ₹${_inrFormat.format(targetValue)}';
  } else if (unit == r'$') {
    valueDisplay =
        '\$${_usFormat.format(currentValue)} / \$${_usFormat.format(targetValue)}';
  } else if (unit.toUpperCase() == 'K') {
    valueDisplay =
        '${formatAmount(currentValue)} / ${formatAmount(targetValue)} K';
  } else if (unitPosition == UnitPosition.prefix && unit.isNotEmpty) {
    valueDisplay =
        '$unit${formatAmount(currentValue)} / $unit${formatAmount(targetValue)}';
  } else if (unit.isNotEmpty) {
    valueDisplay =
        '${formatAmount(currentValue)} / ${formatAmount(targetValue)} $unit';
  } else {
    valueDisplay =
        '${formatAmount(currentValue)} / ${formatAmount(targetValue)}';
  }

  final percentageDisplay = percentage % 1 == 0
      ? '${percentage.toInt()}%'
      : '${percentage.toStringAsFixed(2)}%';

  return ProgressDisplay(
    valueDisplay: valueDisplay,
    percentage: percentage,
    percentageDisplay: percentageDisplay,
  );
}

extension TrackerDisplay on Tracker {
  ColorThemeKey get themeKey => colorThemeKeyOf(colorTheme);

  ProgressDisplay get display => formatProgressDisplay(
    currentValue: currentValue,
    targetValue: targetValue,
    unit: unitLabel ?? '',
    unitPosition: unitPosition,
  );
}

final _inrFormat = NumberFormat('#,##,##0.00', 'en_IN');
final _usFormat = NumberFormat('#,##0.00', 'en_US');
