import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/social/widgets/person_row.dart';
import 'package:upfler_mobile/shared/theme/app_theme.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';

void main() {
  testWidgets('person list shows rows with inset dividers between them', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: buildAppTheme(UiColors.light(), Brightness.light),
        home: const Scaffold(
          body: PersonList(
            children: [
              PersonRow(username: 'ada', name: 'Ada', avatarUrl: null),
              PersonRow(username: 'grace', name: '', avatarUrl: null),
            ],
          ),
        ),
      ),
    );

    expect(find.text('Ada'), findsOneWidget);
    expect(find.text('@ada'), findsOneWidget);
    expect(find.text('@grace'), findsOneWidget);
    expect(find.byType(PersonRowDivider), findsOneWidget);
  });
}
