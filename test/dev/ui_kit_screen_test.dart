import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:upfler_mobile/dev/ui_kit_screen.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/widgets/ui_widgets.dart';

Future<ProviderContainer> _pumpGallery(
  WidgetTester tester,
  ThemeMode mode,
) async {
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  final container = ProviderContainer(
    overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
  );
  addTearDown(container.dispose);
  container.read(themeControllerProvider.notifier).setMode(mode);
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = const Size(390, 844);
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: Consumer(
        builder: (context, ref, _) {
          final settings = ref.watch(themeControllerProvider);
          return MaterialApp(
            theme: themeFor(Brightness.light, settings.accent),
            darkTheme: themeFor(Brightness.dark, settings.accent),
            themeMode: settings.mode,
            builder: (context, child) => UiToastHost(child: child!),
            home: const UiKitScreen(),
          );
        },
      ),
    ),
  );
  await tester.pump();
  return container;
}

Future<void> _scrollThrough(WidgetTester tester) async {
  for (var i = 0; i < 40; i++) {
    await tester.drag(find.byType(ListView), const Offset(0, -400));
    await tester.pump();
    expect(tester.takeException(), isNull);
  }
}

Future<void> _scrollTo(WidgetTester tester, String text) async {
  for (var i = 0; i < 300 && find.text(text).evaluate().isEmpty; i++) {
    await tester.drag(find.byType(ListView), const Offset(0, -300));
    await tester.pump();
  }
}

void main() {
  for (final mode in [ThemeMode.light, ThemeMode.dark]) {
    testWidgets('gallery scrolls without overflow in ${mode.name} mode', (
      tester,
    ) async {
      await _pumpGallery(tester, mode);
      expect(tester.takeException(), isNull);
      await _scrollThrough(tester);
    });

    testWidgets('gallery shows every section header in ${mode.name} mode', (
      tester,
    ) async {
      await _pumpGallery(tester, mode);
      for (final title in uiKitSections) {
        await _scrollTo(tester, title);
        expect(find.text(title), findsOneWidget, reason: title);
      }
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('sheet, confirm, menu and toast buttons open their overlays', (
    tester,
  ) async {
    await _pumpGallery(tester, ThemeMode.light);

    await _scrollTo(tester, 'Overlays');
    await tester.ensureVisible(find.text('Open sheet'));
    await tester.pump();
    await tester.tap(find.text('Open sheet'));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Sheet title'), findsOneWidget);
    expect(find.text('Sheet body'), findsOneWidget);
    expect(find.bySemanticsLabel('Close dialog'), findsOneWidget);
    Navigator.of(tester.element(find.text('Sheet body'))).pop();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Sheet body'), findsNothing);

    await tester.ensureVisible(find.text('Open confirm'));
    await tester.pump();
    await tester.tap(find.text('Open confirm'));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Delete habit?'), findsOneWidget);
    expect(find.text('This cannot be undone.'), findsOneWidget);
    await tester.ensureVisible(find.text('Cancel'));
    await tester.pump();
    await tester.tap(find.text('Cancel'));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Delete habit?'), findsNothing);

    await tester.ensureVisible(find.text('Open menu'));
    await tester.pump();
    await tester.tap(find.text('Open menu'));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Edit'), findsOneWidget);
    expect(find.text('Delete'), findsOneWidget);
    await tester.ensureVisible(find.text('Edit'));
    await tester.pump();
    await tester.tap(find.text('Edit'));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Edit'), findsNothing);

    await tester.ensureVisible(find.text('Show toast'));
    await tester.pump();
    await tester.tap(find.text('Show toast'));
    await tester.pump();
    expect(find.text('Saved to your habits'), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
    await tester.pump(const Duration(milliseconds: 500));

    await tester.ensureVisible(find.text('Reward burst'));
    await tester.pump();
    await tester.tap(find.text('Reward burst'));
    await tester.pump();
    expect(find.text('+20 XP'), findsOneWidget);
    await tester.pump(UiRewardBurst.duration);
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('+20 XP'), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
