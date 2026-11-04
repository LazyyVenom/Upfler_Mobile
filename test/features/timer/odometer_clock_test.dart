import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/timer/widgets/odometer_clock.dart';
import 'package:upfler_mobile/features/timer/widgets/odometer_digit.dart';
import 'package:upfler_mobile/shared/theme/accents.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';

Future<void> _pump(WidgetTester tester, int seconds, double width) async {
  await tester.binding.setSurfaceSize(Size(width, 800));
  addTearDown(() => tester.binding.setSurfaceSize(null));
  await tester.pumpWidget(
    MaterialApp(
      theme: themeFor(Brightness.light, AccentId.indigo),
      home: Scaffold(
        body: Center(child: OdometerClock(totalSeconds: seconds)),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('1:25:00 fits one line at 320px as h:mm:ss', (tester) async {
    await _pump(tester, 5100, 320);

    expect(tester.takeException(), isNull);
    expect(
      find.descendant(
        of: find.byType(OdometerClock),
        matching: find.byType(Row),
      ),
      findsOneWidget,
    );
    expect(find.byType(Wrap), findsNothing);
    expect(find.byType(OdometerDigit), findsNWidgets(5));
    expect(
      tester.getSize(find.byType(OdometerClock)).width,
      lessThanOrEqualTo(320),
    );
  });

  testWidgets('under an hour shows mm:ss', (tester) async {
    await _pump(tester, 1500, 320);

    expect(find.byType(OdometerDigit), findsNWidgets(4));
    expect(tester.takeException(), isNull);
  });

  testWidgets('reserved hours keep the clock size across the hour boundary', (
    tester,
  ) async {
    Future<Size> sizeFor(int seconds) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: themeFor(Brightness.light, AccentId.indigo),
          home: Scaffold(
            body: Center(
              child: OdometerClock(totalSeconds: seconds, reserveHours: true),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      return tester.getSize(find.byType(OdometerClock));
    }

    final under = await sizeFor(3599);
    final over = await sizeFor(3600);
    expect(under, over);
  });

  testWidgets('reserved hours keep visible digits centred', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: themeFor(Brightness.light, AccentId.indigo),
        home: const Scaffold(
          body: Center(
            child: OdometerClock(totalSeconds: 3599, reserveHours: true),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final digits = find.byType(OdometerDigit);
    expect(digits, findsNWidgets(9));
    final left = tester.getTopLeft(digits.at(5)).dx;
    final right = tester.getTopRight(digits.last).dx;
    final clock = tester.getRect(find.byType(OdometerClock));
    expect((left + right) / 2, closeTo(clock.center.dx, 1));
  });
}
