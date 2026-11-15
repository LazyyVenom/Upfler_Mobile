import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/tasks/widgets/task_sheet.dart';
import 'package:upfler_mobile/shared/theme/app_theme.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';

void main() {
  testWidgets('visibility row fits at 375px with large text', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(375, 812);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          theme: buildAppTheme(UiColors.light(), Brightness.light),
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: const TextScaler.linear(1.3)),
            child: child!,
          ),
          home: const Scaffold(body: SingleChildScrollView(child: TaskForm())),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Visibility'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('due date row opens the native date picker', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          theme: buildAppTheme(
            UiColors.light(),
            Brightness.light,
          ).copyWith(platform: TargetPlatform.iOS),
          home: const Scaffold(body: SingleChildScrollView(child: TaskForm())),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('No due date'), findsOneWidget);
    await tester.tap(find.text('No due date'));
    await tester.pumpAndSettle();
    expect(find.byType(CupertinoDatePicker), findsOneWidget);

    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    expect(find.text('No due date'), findsNothing);

    await tester.tap(
      find
          .byWidgetPredicate(
            (w) =>
                w is FaIcon &&
                w.icon?.codePoint == FontAwesomeIcons.xmark.codePoint,
          )
          .first,
    );
    await tester.pumpAndSettle();
    expect(find.text('No due date'), findsOneWidget);
  });
}
