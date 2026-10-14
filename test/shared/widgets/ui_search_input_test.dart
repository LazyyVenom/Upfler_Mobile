import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/shared/theme/accents.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/widgets/ui_input.dart';
import 'package:upfler_mobile/shared/widgets/ui_search_input.dart';

import 'widget_test_host.dart';

void main() {
  for (final brightness in Brightness.values) {
    for (final size in UiInputSize.values) {
      testWidgets('builds ${size.name} in $brightness', (tester) async {
        await tester.pumpWidget(
          widgetTestHost(UiSearchInput(size: size), brightness: brightness),
        );
        expect(find.text('Search...'), findsOneWidget);
        expect(find.byType(FaIcon), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }
  }

  testWidgets('clear button appears only when text is present and empties it', (
    tester,
  ) async {
    final controller = TextEditingController();
    addTearDown(controller.dispose);
    final changes = <String>[];
    await tester.pumpWidget(
      widgetTestHost(
        UiSearchInput(controller: controller, onChanged: changes.add),
      ),
    );
    expect(find.byKey(const ValueKey('ui-search-clear')), findsNothing);

    await tester.enterText(find.byType(TextField), 'habit');
    await tester.pump();
    expect(find.byKey(const ValueKey('ui-search-clear')), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('ui-search-clear')));
    await tester.pump();
    expect(controller.text, isEmpty);
    expect(changes, ['habit', '']);
    expect(find.byKey(const ValueKey('ui-search-clear')), findsNothing);
  });

  testWidgets('without debounce onChanged fires on every change', (
    tester,
  ) async {
    final changes = <String>[];
    await tester.pumpWidget(
      widgetTestHost(UiSearchInput(onChanged: changes.add)),
    );
    await tester.enterText(find.byType(TextField), 'ha');
    await tester.enterText(find.byType(TextField), 'habit');
    expect(changes, ['ha', 'habit']);
  });

  testWidgets('debounce fires once after the input settles', (tester) async {
    final changes = <String>[];
    await tester.pumpWidget(
      widgetTestHost(
        UiSearchInput(
          debounce: const Duration(milliseconds: 300),
          onChanged: changes.add,
        ),
      ),
    );
    await tester.enterText(find.byType(TextField), 'ha');
    await tester.pump(const Duration(milliseconds: 200));
    await tester.enterText(find.byType(TextField), 'habit');
    await tester.pump(const Duration(milliseconds: 200));
    expect(changes, isEmpty);

    await tester.pump(const Duration(milliseconds: 300));
    expect(changes, ['habit']);
  });

  testWidgets('disabled search ignores the clear button', (tester) async {
    final controller = TextEditingController(text: 'habit');
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      widgetTestHost(UiSearchInput(controller: controller, enabled: false)),
    );
    await tester.tap(find.byKey(const ValueKey('ui-search-clear')));
    await tester.pump();
    expect(controller.text, 'habit');
  });

  testWidgets('clear icon uses the muted text token', (tester) async {
    final controller = TextEditingController(text: 'x');
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      widgetTestHost(UiSearchInput(controller: controller)),
    );
    final icon = tester.widgetList<FaIcon>(find.byType(FaIcon)).last;
    expect(
      icon.color,
      uiColorsFor(Brightness.light, AccentId.indigo).textMuted,
    );
  });
}
