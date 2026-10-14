import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/treasure/models/collectible_card.dart';
import 'package:upfler_mobile/features/treasure/widgets/card_inspect_sheet.dart';
import 'package:upfler_mobile/shared/theme/app_theme.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';

const _card = CollectibleCard(
  id: 'skin-1',
  name: 'Trainer',
  category: CardCategory.skin,
  requiredCount: 3,
);

void main() {
  testWidgets('Go to button navigates after the sheet closes', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(900, 1600);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () => showModalBottomSheet<void>(
                  context: context,
                  builder: (_) => const CardInspectSheet(
                    card: _card,
                    currentCount: 3,
                    isUnlocked: true,
                  ),
                ),
                child: const Text('open'),
              ),
            ),
          ),
        ),
        GoRoute(
          path: '/you',
          builder: (context, state) => const Scaffold(body: Text('you')),
        ),
      ],
    );
    await tester.pumpWidget(
      MaterialApp.router(
        theme: buildAppTheme(UiColors.light(), Brightness.light),
        routerConfig: router,
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Go to Avatar Studio'));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(router.state.uri.path, '/you');
    expect(router.state.uri.queryParameters['studio'], '1');
  });
}
