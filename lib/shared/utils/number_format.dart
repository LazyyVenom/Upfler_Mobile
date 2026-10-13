import 'package:intl/intl.dart';

final _formatters = <int, NumberFormat>{};

String formatAmount(num value, {int maxFractionDigits = 2}) {
  if (value.isNaN || value.isInfinite) {
    return '0';
  }
  final formatter = _formatters.putIfAbsent(maxFractionDigits, () {
    return NumberFormat.decimalPatternDigits(locale: 'en_US')
      ..minimumFractionDigits = 0
      ..maximumFractionDigits = maxFractionDigits;
  });
  return formatter.format(value);
}
