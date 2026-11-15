import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/habits/models/habit_enums.dart';
import 'package:upfler_mobile/features/habits/models/user_habit.dart';
import 'package:upfler_mobile/features/profile/models/public_profile.dart';
import 'package:upfler_mobile/features/profile/widgets/tabs/habits_tab.dart';
import 'package:upfler_mobile/shared/theme/accents.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';

void main() {
  testWidgets('profile habit streak badges use each habit target period', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          theme: themeFor(Brightness.light, AccentId.indigo),
          home: const Scaffold(
            body: SingleChildScrollView(
              child: HabitsTab(
                mine: false,
                profile: PublicProfile(
                  name: 'Ada',
                  username: 'ada',
                  userProgress: {
                    'PUBLIC': [
                      UserHabit(
                        templateId: 't1',
                        name: 'Walk',
                        value: 1,
                        streak: 2,
                        targetValue: 3,
                        targetType: TargetType.weekly,
                      ),
                      UserHabit(
                        templateId: 't2',
                        name: 'Read',
                        value: 5,
                        streak: 5,
                        targetValue: 5,
                        targetType: TargetType.daily,
                      ),
                    ],
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );

    expect(find.byTooltip('2 Week Streak'), findsOneWidget);
    expect(find.byTooltip('5 Day Streak'), findsOneWidget);
    expect(find.byTooltip('2 Day Streak'), findsNothing);
  });

  testWidgets('Browse templates pushes the templates page', (tester) async {
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const Scaffold(
            body: SingleChildScrollView(
              child: HabitsTab(
                mine: true,
                profile: PublicProfile(name: 'Ada', username: 'ada'),
              ),
            ),
          ),
          routes: [
            GoRoute(
              path: 'today/templates',
              builder: (context, state) =>
                  const Scaffold(body: Text('TEMPLATES PAGE')),
            ),
          ],
        ),
        GoRoute(
          path: '/today/templates',
          builder: (context, state) =>
              const Scaffold(body: Text('TEMPLATES PAGE')),
        ),
      ],
    );
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp.router(
          theme: themeFor(Brightness.light, AccentId.indigo),
          routerConfig: router,
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Browse templates'));
    await tester.pumpAndSettle();

    expect(find.text('TEMPLATES PAGE'), findsOneWidget);
    expect(router.canPop(), isTrue);
  });
}
