import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/treasure/screens/treasure_screen.dart';
import 'package:upfler_mobile/features/treasure/widgets/collectible_card_view.dart';
import 'package:upfler_mobile/shared/theme/accents.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/widgets/ui_reward_burst.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

import '../../support/fake_responder_adapter.dart';
import '../../support/test_app.dart';
import 'treasure_fixtures.dart';

FakeResponderAdapter _adapter({
  bool canClaimDaily = true,
  int openStatus = 200,
  Map<String, int>? chestCounts,
}) {
  return FakeResponderAdapter((options) {
    switch ('${options.method} ${options.path}') {
      case 'GET /treasure/me':
        return (
          200,
          treasureMeJson(
            canClaimDaily: canClaimDaily,
            chestCounts: chestCounts,
          ),
        );
      case 'GET /treasure/catalog':
        return (200, treasureCatalogJson());
      case 'GET /treasure/history':
        return (200, <Object>[]);
      case 'GET /rewards/me':
        return (200, <Object>[]);
      case 'POST /treasure/chests/WOODEN/open':
        if (openStatus != 200) {
          return (openStatus, {'detail': 'Chest vault is sealed'});
        }
        return (200, chestOpeningJson());
      case 'POST /treasure/daily-claim':
        return (200, {'tier': 'IRON'});
    }
    return (404, {'detail': 'missing ${options.method} ${options.path}'});
  });
}

Future<void> _wait(WidgetTester tester, int milliseconds) async {
  await tester.runAsync(
    () => Future<void>.delayed(Duration(milliseconds: milliseconds)),
  );
  await tester.pump(Duration(milliseconds: milliseconds));
  await tester.pump(const Duration(milliseconds: 400));
}

Future<void> _tap(WidgetTester tester, Finder finder) async {
  await tester.runAsync(() async {
    await tester.tap(finder);
    await Future<void>.delayed(const Duration(milliseconds: 100));
  });
  await tester.pump(const Duration(milliseconds: 400));
}

Future<void> _mount(
  WidgetTester tester,
  FakeResponderAdapter adapter, {
  Size size = const Size(800, 2400),
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  final overrides = await tester.runAsync(
    () => testOverrides(adapter: adapter),
  );
  await tester.runAsync(() async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: overrides!,
        child: MaterialApp(
          theme: themeFor(Brightness.light, AccentId.indigo),
          home: const UiToastHost(child: TreasureScreen()),
        ),
      ),
    );
    await Future<void>.delayed(const Duration(milliseconds: 100));
  });
  await tester.pump();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('chest tiles stack in one column on a phone width', (
    tester,
  ) async {
    await _mount(tester, _adapter(), size: const Size(402, 2400));

    final wooden = tester.getTopLeft(find.text('Wooden Chest'));
    final iron = tester.getTopLeft(find.text('Iron Chest'));
    final gold = tester.getTopLeft(find.text('Gold Chest'));
    expect(iron.dx, wooden.dx);
    expect(gold.dx, wooden.dx);
    expect(iron.dy, greaterThan(wooden.dy));
    expect(gold.dy, greaterThan(iron.dy));
  });

  testWidgets('shows chest counts, collection progress and the daily button', (
    tester,
  ) async {
    await _mount(tester, _adapter());

    expect(find.text('Treasures'), findsOneWidget);
    expect(find.text('Wooden Chest'), findsOneWidget);
    expect(find.text('x2'), findsOneWidget);
    expect(find.text('x0'), findsOneWidget);
    expect(find.text('x1'), findsOneWidget);
    expect(find.text('Collection Progress'), findsOneWidget);
    expect(find.text('1 / 2 (50%)'), findsOneWidget);
    expect(find.text('Daily Chest'), findsOneWidget);
    expect(find.text('Recent Rewards'), findsOneWidget);
  });

  testWidgets('daily chest claim posts the claim and bursts the chest', (
    tester,
  ) async {
    final adapter = _adapter();
    await _mount(tester, adapter);

    await _tap(tester, find.text('Daily Chest'));
    await _wait(tester, 50);

    expect(
      adapter.requests.any(
        (r) => r.method == 'POST' && r.path == '/treasure/daily-claim',
      ),
      isTrue,
    );
    expect(
      find.descendant(
        of: find.byType(UiRewardBurst),
        matching: find.text('Iron Chest'),
      ),
      findsOneWidget,
    );
  });

  testWidgets('daily chest is disabled when already claimed', (tester) async {
    final adapter = _adapter(canClaimDaily: false);
    await _mount(tester, adapter);

    await _tap(tester, find.text('Daily Chest'));
    await _wait(tester, 50);

    expect(
      adapter.requests.where((r) => r.path == '/treasure/daily-claim'),
      isEmpty,
    );
  });

  testWidgets(
    'opening a chest posts the open call and reveals the drawn cards',
    (tester) async {
      final adapter = _adapter();
      await _mount(tester, adapter);

      await _tap(tester, find.text('Wooden Chest'));
      await _wait(tester, 50);
      expect(find.text('Open Chest'), findsOneWidget);

      await _tap(tester, find.text('Open Chest'));
      await _wait(tester, 1200);

      expect(
        adapter.requests.any(
          (r) => r.method == 'POST' && r.path == '/treasure/chests/WOODEN/open',
        ),
        isTrue,
      );
      expect(find.text('1 New Item Unlocked!'), findsNothing);
      expect(find.byType(CollectibleCardView), findsWidgets);
      await _tap(tester, find.byType(CollectibleCardView).last);
      await _wait(tester, 50);
      expect(find.text('Rosy Anime Blush'), findsOneWidget);
    },
  );

  testWidgets('a failed chest open shows the API error in the sheet', (
    tester,
  ) async {
    await _mount(tester, _adapter(openStatus: 409));

    await _tap(tester, find.text('Wooden Chest'));
    await _wait(tester, 50);
    await _tap(tester, find.text('Open Chest'));
    await _wait(tester, 1200);

    expect(find.text('Chest vault is sealed'), findsOneWidget);
    expect(find.text('Open Chest'), findsOneWidget);
  });

  testWidgets('card album tab lists the catalog with filter counts', (
    tester,
  ) async {
    await _mount(tester, _adapter());

    await _tap(tester, find.text('Card Album'));
    await _wait(tester, 20);

    expect(find.text('Card Album & Vault'), findsOneWidget);
    expect(find.text('All Cards (2)'), findsOneWidget);
    expect(find.text('Pet Cards (1)'), findsOneWidget);
    expect(find.text('Rosy Anime Blush'), findsOneWidget);
  });
}
