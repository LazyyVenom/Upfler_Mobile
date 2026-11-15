import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/shared/theme/app_theme.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_date_picker.dart';

Widget _host(TargetPlatform platform, void Function(BuildContext) onOpen) {
  final theme = buildAppTheme(
    UiColors.light(),
    Brightness.light,
  ).copyWith(platform: platform);
  return MaterialApp(
    theme: theme,
    home: Scaffold(
      body: Builder(
        builder: (context) => TextButton(
          onPressed: () => onOpen(context),
          child: const Text('open'),
        ),
      ),
    ),
  );
}

void main() {
  testWidgets('iOS shows the wheel picker and returns the date on Done', (
    tester,
  ) async {
    DateTime? result;
    await tester.pumpWidget(
      _host(TargetPlatform.iOS, (context) async {
        result = await showUiDatePicker(
          context,
          initial: DateTime(2026, 11, 15),
          first: DateTime(2026, 1, 1),
          last: DateTime(2026, 12, 31),
        );
      }),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    expect(find.byType(CupertinoDatePicker), findsOneWidget);
    expect(find.text('Clear'), findsNothing);
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();

    expect(result, DateTime(2026, 11, 15));
  });

  testWidgets('iOS cancel returns null and clear invokes onClear', (
    tester,
  ) async {
    DateTime? result = DateTime(2000);
    var cleared = false;
    await tester.pumpWidget(
      _host(TargetPlatform.iOS, (context) async {
        result = await showUiDatePicker(
          context,
          initial: DateTime(2026, 11, 15),
          allowClear: true,
          onClear: () => cleared = true,
        );
      }),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(result, isNull);
    expect(cleared, isFalse);

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Clear'));
    await tester.pumpAndSettle();
    expect(result, isNull);
    expect(cleared, isTrue);
  });

  testWidgets('Android shows the material date dialog', (tester) async {
    DateTime? result;
    await tester.pumpWidget(
      _host(TargetPlatform.android, (context) async {
        result = await showUiDatePicker(
          context,
          initial: DateTime(2026, 11, 15),
        );
      }),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    expect(find.byType(DatePickerDialog), findsOneWidget);
    expect(find.byType(CupertinoDatePicker), findsNothing);
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    expect(result, DateTime(2026, 11, 15));
  });
}
