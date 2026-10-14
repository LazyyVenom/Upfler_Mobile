import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_menu.dart';

import 'widget_test_host.dart';

Widget _menuHost({
  required List<UiMenuItem> items,
  Brightness brightness = Brightness.light,
}) {
  return widgetTestHost(
    Builder(
      builder: (context) => TextButton(
        onPressed: () => showUiMenu(context, items: items),
        child: const Text('more'),
      ),
    ),
    brightness: brightness,
  );
}

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('menu builds in $brightness with destructive item colored', (
      tester,
    ) async {
      await tester.pumpWidget(
        _menuHost(
          brightness: brightness,
          items: [
            const UiMenuItem(label: 'Edit'),
            const UiMenuItem(label: 'Delete', destructive: true),
          ],
        ),
      );
      await tester.tap(find.text('more'));
      await tester.pumpAndSettle();
      expect(find.text('Edit'), findsOneWidget);
      final ui = uiColorsFor(brightness, AccentId.indigo);
      expect(tester.widget<Text>(find.text('Delete')).style?.color, ui.danger);
      expect(tester.widget<Text>(find.text('Edit')).style?.color, ui.text);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('tapping an item closes the menu and runs its callback', (
    tester,
  ) async {
    var edited = 0;
    var deleted = 0;
    await tester.pumpWidget(
      _menuHost(
        items: [
          UiMenuItem(label: 'Edit', onSelected: () => edited++),
          UiMenuItem(
            label: 'Delete',
            destructive: true,
            onSelected: () => deleted++,
          ),
        ],
      ),
    );
    await tester.tap(find.text('more'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    expect(deleted, 1);
    expect(edited, 0);
    expect(find.text('Edit'), findsNothing);
  });

  testWidgets('disabled item does not run and keeps the menu open', (
    tester,
  ) async {
    var archived = 0;
    await tester.pumpWidget(
      _menuHost(
        items: [
          UiMenuItem(
            label: 'Archive',
            disabled: true,
            onSelected: () => archived++,
          ),
        ],
      ),
    );
    await tester.tap(find.text('more'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Archive'));
    await tester.pumpAndSettle();
    expect(archived, 0);
    expect(find.text('Archive'), findsOneWidget);
  });

  testWidgets('tapping outside the menu dismisses it', (tester) async {
    await tester.pumpWidget(
      _menuHost(items: [const UiMenuItem(label: 'Edit')]),
    );
    await tester.tap(find.text('more'));
    await tester.pumpAndSettle();
    expect(find.text('Edit'), findsOneWidget);

    await tester.tapAt(const Offset(4, 4));
    await tester.pumpAndSettle();
    expect(find.text('Edit'), findsNothing);
  });

  testWidgets('menu opens below and aligned to the right edge of its anchor', (
    tester,
  ) async {
    await tester.pumpWidget(
      _menuHost(items: [const UiMenuItem(label: 'Edit')]),
    );
    final anchor = tester.getRect(find.byType(TextButton));
    await tester.tap(find.text('more'));
    await tester.pumpAndSettle();

    final menuRect = tester.getRect(
      find
          .ancestor(of: find.text('Edit'), matching: find.byType(DecoratedBox))
          .first,
    );
    expect(menuRect.top, greaterThan(anchor.bottom));
    expect(menuRect.right + UiSpace.s1, closeTo(anchor.right, 1));
    expect(menuRect.width + 2 * UiSpace.s1, greaterThanOrEqualTo(128));
  });

  testWidgets('menu flips above its anchor when there is no room below', (
    tester,
  ) async {
    await tester.pumpWidget(
      widgetTestHost(
        Align(
          alignment: Alignment.bottomCenter,
          child: Builder(
            builder: (context) => TextButton(
              onPressed: () => showUiMenu(
                context,
                items: const [
                  UiMenuItem(label: 'Edit'),
                  UiMenuItem(label: 'Share'),
                  UiMenuItem(label: 'Delete', destructive: true),
                ],
              ),
              child: const Text('more'),
            ),
          ),
        ),
      ),
    );
    final anchor = tester.getRect(find.byType(TextButton));
    await tester.tap(find.text('more'));
    await tester.pumpAndSettle();

    final menuRect = tester.getRect(
      find
          .ancestor(of: find.text('Edit'), matching: find.byType(DecoratedBox))
          .first,
    );
    expect(menuRect.bottom, lessThanOrEqualTo(anchor.top));
    expect(menuRect.top, greaterThanOrEqualTo(0));
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'menu row fires onTap, is a labelled button and dims without onTap',
    (tester) async {
      final semantics = tester.ensureSemantics();
      var taps = 0;
      await tester.pumpWidget(
        themedWidgetTestHost(UiMenuRow(label: 'Edit', onTap: () => taps++)),
      );
      final node = tester.getSemantics(find.byType(UiMenuRow));
      expect(node.label, 'Edit');
      expect(node.flagsCollection.isButton, isTrue);
      await tester.tap(find.text('Edit'));
      expect(taps, 1);

      await tester.pumpWidget(
        themedWidgetTestHost(const UiMenuRow(label: 'Locked')),
      );
      final dimmed = tester.widget<Opacity>(
        find.ancestor(of: find.text('Locked'), matching: find.byType(Opacity)),
      );
      expect(dimmed.opacity, 0.4);
      semantics.dispose();
    },
  );

  testWidgets('menu row text uses the xs medium website size', (tester) async {
    await tester.pumpWidget(
      themedWidgetTestHost(
        UiMenuRow(label: 'Delete', destructive: true, onTap: () {}),
      ),
    );
    final text = tester.widget<Text>(find.text('Delete'));
    expect(text.style!.fontSize, 12);
    expect(text.style!.fontWeight, FontWeight.w500);
  });
}
