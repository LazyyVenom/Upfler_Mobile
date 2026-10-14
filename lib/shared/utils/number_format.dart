import 'package:intl/intl.dart';

final _formatters = <int, NumberFormat>{};

final inrCurrencyFormat = NumberFormat('#,##,##0.00', 'en_IN');
final usCurrencyFormat = NumberFormat('#,##0.00', 'en_US');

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
