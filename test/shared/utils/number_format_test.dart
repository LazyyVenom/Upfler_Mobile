import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/shared/utils/number_format.dart';

void main() {
  test('formats like the website formatAmount', () {
    expect(formatAmount(1234.5), '1,234.5');
    expect(formatAmount(2), '2');
    expect(formatAmount(1.23456), '1.23');
    expect(formatAmount(1.23456, maxFractionDigits: 0), '1');
    expect(formatAmount(double.nan), '0');
    expect(formatAmount(double.infinity), '0');
  });
}
