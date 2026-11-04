import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/core/models/reward_summary.dart';
import 'package:upfler_mobile/shared/utils/reward_toasts.dart';
import 'package:upfler_mobile/shared/widgets/ui_reward_burst.dart';

import 'test_app.dart';

const _items = [
  UiRewardBurstItem(icon: FontAwesomeIcons.bolt, label: '+20 XP'),
  UiRewardBurstItem(icon: FontAwesomeIcons.coins, label: '+2'),
];

void main() {
  testWidgets('burst pops at the source, rises and removes itself', (
    tester,
  ) async {
    final haptics = <String>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'HapticFeedback.vibrate') {
          haptics.add(call.arguments as String);
        }
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );
    await tester.pumpWidget(
      testApp(
        home: Align(
          alignment: const Alignment(0, 0.5),
          child: Builder(
            builder: (context) => TextButton(
              onPressed: () => UiRewardBurst.show(context, items: _items),
              child: const Text('source'),
            ),
          ),
        ),
      ),
    );
    final source = tester.getCenter(find.byType(TextButton));

    await tester.tap(find.text('source'));
    await tester.pump();
    await tester.pump();
    expect(find.text('+20 XP'), findsOneWidget);
    expect(find.text('+2'), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(UiRewardBurst),
        matching: find.byType(FaIcon),
      ),
      findsNWidgets(2),
    );
    expect(haptics, ['HapticFeedbackType.lightImpact']);
    expect(
      find.ancestor(
        of: find.text('+20 XP'),
        matching: find.byType(IgnorePointer),
      ),
      findsWidgets,
    );

    await tester.pump(const Duration(milliseconds: 300));
    final pill = find.byType(UiRewardBurst);
    expect((tester.getCenter(pill).dx - source.dx).abs(), lessThan(1));
    expect((tester.getCenter(pill).dy - source.dy).abs(), lessThan(1));
    expect(tester.getCenter(find.text('+20 XP')).dy, lessThan(source.dy - 10));

    await tester.pump(UiRewardBurst.duration);
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.byType(UiRewardBurst), findsNothing);
  });

  testWidgets('burst from inside a sheet falls back to the top centre', (
    tester,
  ) async {
    await tester.pumpWidget(
      testApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () => showModalBottomSheet<void>(
              context: context,
              builder: (sheetContext) => TextButton(
                onPressed: () =>
                    UiRewardBurst.show(sheetContext, items: _items),
                child: const Text('in sheet'),
              ),
            ),
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('in sheet'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));

    final screen = tester.getSize(find.byType(MaterialApp));
    final center = tester.getCenter(find.byType(UiRewardBurst));
    expect((center.dx - screen.width / 2).abs(), lessThan(1));
    expect(center.dy, lessThan(screen.height / 4));
    await tester.pump(UiRewardBurst.duration);
    await tester.pump();
  });

  testWidgets('burst near the top stays clear of the status bar', (
    tester,
  ) async {
    tester.view.padding = const FakeViewPadding(top: 177);
    addTearDown(tester.view.resetPadding);
    await tester.pumpWidget(
      testApp(
        home: Builder(
          builder: (context) => Align(
            alignment: Alignment.topCenter,
            child: TextButton(
              onPressed: () => UiRewardBurst.show(context, items: _items),
              child: const Text('top'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('top'));
    await tester.pump();
    await tester.pump();

    final top = 177 / tester.view.devicePixelRatio;
    final pill = tester.getRect(find.byType(UiRewardBurst));
    expect(pill.top, greaterThanOrEqualTo(top + 8 + UiRewardBurst.rise));
    await tester.pump(UiRewardBurst.duration);
    await tester.pump(const Duration(milliseconds: 100));
  });

  testWidgets('announceRewards shows one combined pill', (tester) async {
    await tester.pumpWidget(
      testApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () => announceRewards(
              context,
              const RewardSummary(
                xp: 20,
                treats: 2,
                petXp: 0,
                chestTier: 'GOLD',
                leveledUp: true,
                newLevel: 4,
              ),
            ),
            child: const Text('go'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('go'));
    await tester.pump();
    await tester.pump();

    expect(find.byType(UiRewardBurst), findsOneWidget);
    expect(find.text('+20 XP'), findsOneWidget);
    expect(find.text('+2'), findsOneWidget);
    expect(find.text('Gold chest'), findsOneWidget);
    expect(find.text('Level 4'), findsOneWidget);

    await tester.pump(UiRewardBurst.duration);
    expect(find.byType(UiRewardBurst), findsOneWidget);
    await tester.pump(
      UiRewardBurst.emphasizedDuration - UiRewardBurst.duration,
    );
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.byType(UiRewardBurst), findsNothing);
  });

  testWidgets('empty rewards show nothing', (tester) async {
    await tester.pumpWidget(
      testApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () => announceRewards(
              context,
              const RewardSummary(xp: 0, treats: 0, petXp: 0),
            ),
            child: const Text('go'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('go'));
    await tester.pump();
    expect(find.byType(UiRewardBurst), findsNothing);
  });
}
