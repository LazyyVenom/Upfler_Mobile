import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/habits/screens/habit_templates_screen.dart';
import 'package:upfler_mobile/features/habits/screens/habits_screen.dart';
import 'package:upfler_mobile/features/pets/widgets/pet_quote_card.dart';
import 'package:upfler_mobile/features/tasks/screens/task_jar_screen.dart';
import 'package:upfler_mobile/features/tasks/widgets/task_jar.dart';
import 'package:upfler_mobile/features/tasks/widgets/task_sections_list.dart';
import 'package:upfler_mobile/features/today/screens/today_screen.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/utils/clock.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_segmented_toggle.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

import '../../support/fake_responder_adapter.dart';
import '../../support/test_app.dart';
import '../auth/auth_fonts.dart';

Map<String, Object?> _page(List<Object?> items) => {
  'items': items,
  'total': items.length,
  'page': 1,
  'size': 100,
  'pages': 1,
};

Map<String, Object?> _template(String id, String name) => {
  'id': id,
  'category_name': 'Health',
  'name': name,
  'icon_url': null,
  'habit_type': 'POSITIVE',
  'unit_name': 'Minutes',
  'unit_abbreviation': 'min',
};

final _templates = [
  for (var i = 1; i <= 8; i++) _template('t$i', 'Template $i'),
];

const _habit = {
  'template_id': 't-water',
  'name': 'Water',
  'value': 0,
  'streak': 0,
  'target_value': 8,
  'unit_name': 'Glasses',
  'unit_abbreviation': 'gl',
  'min_value': 0,
  'target_type': 'DAILY',
  'publishing_type': 'PUBLIC',
};

FakeResponderAdapter _adapter({
  Map<String, Object?>? petQuote,
  bool withHabit = false,
}) {
  return FakeResponderAdapter((options) {
    final path = options.path;
    if (path == '/pets/quote' && petQuote != null) return (200, petQuote);
    if (path == '/habits/me') return (200, [if (withHabit) _habit]);
    if (path == '/habits/logs') return (200, <Object?>[]);
    if (path == '/habits/templates') return (200, _page(_templates));
    if (path == '/habits/templates/me') return (200, _page([]));
    if (path == '/categories') return (200, _page([]));
    if (path == '/tasks/me/stats') {
      return (200, {'completed_total': 3, 'open_total': 0});
    }
    if (path == '/tasks/me') return (200, _page([]));
    return (404, {'detail': 'not found: $path'});
  });
}

Future<GoRouter> _pump(
  WidgetTester tester,
  String location, {
  Map<String, Object?>? petQuote,
  bool withHabit = false,
  void Function(FakeResponderAdapter adapter)? onAdapter,
}) async {
  tester.view.physicalSize = const Size(402, 874);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final router = GoRouter(
    initialLocation: location,
    routes: [
      GoRoute(
        path: '/today',
        builder: (context, state) => TodayScreen(
          key: ValueKey(state.uri.queryParameters['create']),
          segment: todaySegmentFrom(state.uri.queryParameters['tab']),
        ),
        routes: [
          GoRoute(
            path: 'templates',
            builder: (context, state) => const HabitTemplatesScreen(),
          ),
          GoRoute(
            path: 'jar',
            builder: (context, state) => const TaskJarScreen(),
          ),
        ],
      ),
    ],
  );
  addTearDown(router.dispose);
  final adapter = _adapter(petQuote: petQuote, withHabit: withHabit);
  onAdapter?.call(adapter);
  final overrides = await testOverrides(adapter: adapter);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        ...overrides,
        currentUsernameProvider.overrideWithValue('anubhav'),
        profileTimeZoneProvider.overrideWithValue('UTC'),
        clockProvider.overrideWithValue(() => DateTime.utc(2026, 10, 21, 12)),
      ],
      child: MaterialApp.router(
        theme: themeFor(Brightness.light, AccentId.indigo),
        builder: (context, child) => UiToastHost(child: child!),
        routerConfig: router,
      ),
    ),
  );
  await tester.pumpAndSettle();
  return router;
}

String _location(GoRouter router) => router.state.uri.toString();

void main() {
  useAuthFonts();

  testWidgets('defaults to Habits with a six-template row', (tester) async {
    await _pump(tester, '/today', withHabit: true);

    expect(find.text('Today'), findsOneWidget);
    expect(find.byType(HabitsScreen), findsOneWidget);
    expect(find.byType(TaskSectionsList), findsNothing);
    expect(find.text('Start a new habit'), findsOneWidget);
    expect(find.text('Template 1'), findsOneWidget);
    await tester.drag(find.text('Template 1'), const Offset(-2000, 0));
    await tester.pumpAndSettle();
    expect(find.text('Template 6'), findsOneWidget);
    expect(find.text('Template 7'), findsNothing);
    expect(find.byKey(const Key('today-jar')), findsNothing);
  });

  testWidgets('lists four first habits when there are none', (tester) async {
    await _pump(tester, '/today');

    expect(find.text('Pick your first habit'), findsOneWidget);
    expect(find.text('Start a new habit'), findsNothing);
    expect(find.text('Template 4'), findsOneWidget);
    expect(find.text('Template 5'), findsNothing);
  });

  testWidgets('shows the pet quote card above the segments', (tester) async {
    await _pump(
      tester,
      '/today',
      petQuote: {
        'quote': {
          'id': 'q1',
          'text': 'Well begun is half done.',
          'author': 'Aristotle',
          'category': 'WISDOM',
        },
        'pet': {
          'id': 'p1',
          'nickname': 'Ember',
          'species_id': 'fox',
          'level': 3,
        },
      },
    );

    final card = find.descendant(
      of: find.byType(PetQuoteCard),
      matching: find.byType(UiCard),
    );
    final toggle = find.byWidgetPredicate((w) => w is UiSegmentedToggle);
    expect(find.text('Well begun is half done.'), findsOneWidget);
    expect(
      tester.getBottomLeft(card).dy,
      lessThan(tester.getTopLeft(toggle).dy),
    );
    expect(tester.getTopLeft(card).dx, UiSpace.s4);
    expect(tester.getTopRight(card).dx, 402 - UiSpace.s4);
  });

  testWidgets('pull to refresh fetches the pet quote again', (tester) async {
    late FakeResponderAdapter adapter;
    await _pump(tester, '/today', onAdapter: (a) => adapter = a);
    int quotes() =>
        adapter.requests.where((r) => r.path == '/pets/quote').length;
    final before = quotes();

    await tester.fling(find.text('Template 1'), const Offset(0, 400), 1000);
    await tester.pumpAndSettle();

    expect(quotes(), before + 1);
  });

  testWidgets('?tab=tasks opens Tasks with the jar action', (tester) async {
    await _pump(tester, '/today?tab=tasks');

    expect(find.byType(TaskSectionsList), findsOneWidget);
    expect(find.byType(HabitsScreen), findsNothing);
    expect(find.text('No tasks yet'), findsOneWidget);
    expect(find.byKey(const Key('today-jar')), findsOneWidget);
  });

  testWidgets('switching segments updates ?tab', (tester) async {
    final router = await _pump(tester, '/today');

    await tester.tap(find.text('Tasks'));
    await tester.pumpAndSettle();

    expect(_location(router), '/today?tab=tasks');
    expect(find.byType(TaskSectionsList), findsOneWidget);
  });

  testWidgets('swiping the content switches segments and updates ?tab', (
    tester,
  ) async {
    final router = await _pump(tester, '/today');

    await tester.fling(
      find.text('Pick your first habit'),
      const Offset(-300, 0),
      1200,
    );
    await tester.pumpAndSettle();

    expect(_location(router), '/today?tab=tasks');
    expect(find.byType(TaskSectionsList), findsOneWidget);
    expect(find.byKey(const Key('today-jar')), findsOneWidget);

    await tester.fling(find.text('No tasks yet'), const Offset(300, 0), 1200);
    await tester.pumpAndSettle();

    expect(_location(router), '/today?tab=habits');
    expect(find.byType(HabitsScreen), findsOneWidget);
  });

  testWidgets('title and actions share one compact row', (tester) async {
    await _pump(tester, '/today?tab=tasks');

    final title = tester.getCenter(find.text('Today'));
    final jar = tester.getCenter(find.byKey(const Key('today-jar')));
    expect((title.dy - jar.dy).abs(), lessThan(2));
    expect(tester.getTopLeft(find.text('Today')).dy, lessThan(52));
  });

  testWidgets('header, segments and content scroll together', (tester) async {
    await _pump(tester, '/today');
    tester.view.physicalSize = const Size(402, 360);
    await tester.pumpAndSettle();
    final toggle = find.byWidgetPredicate((w) => w is UiSegmentedToggle);
    final titleBefore = tester.getTopLeft(find.text('Today')).dy;
    final toggleBefore = tester.getTopLeft(toggle).dy;

    await tester.drag(find.text('Pick your first habit'), const Offset(0, -40));
    await tester.pump();

    final titleShift = titleBefore - tester.getTopLeft(find.text('Today')).dy;
    final toggleShift = toggleBefore - tester.getTopLeft(toggle).dy;
    expect(titleShift, greaterThan(0));
    expect(toggleShift, titleShift);
  });

  testWidgets('the empty Tasks state is a compact row', (tester) async {
    await _pump(tester, '/today?tab=tasks');

    final empty = find.byKey(const Key('tasks-empty'));
    expect(empty, findsOneWidget);
    expect(tester.getSize(empty).height, lessThan(90));
    expect(find.text('Add task'), findsOneWidget);
  });

  for (final width in [320.0, 375.0]) {
    testWidgets('lays out without overflow at ${width.toInt()}pt', (
      tester,
    ) async {
      await _pump(tester, '/today?tab=tasks');
      tester.view.physicalSize = Size(width, 640);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      await tester.tap(find.text('Habits'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('See all pushes the templates page', (tester) async {
    final router = await _pump(tester, '/today');

    await tester.tap(find.text('See all'));
    await tester.pumpAndSettle();

    expect(_location(router), '/today/templates');
    expect(find.byType(HabitTemplatesScreen), findsOneWidget);
    expect(find.text('Template 8'), findsOneWidget);
    expect(find.text('Your templates'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Back'));
    await tester.pumpAndSettle();
    expect(find.byType(HabitsScreen), findsOneWidget);
  });

  testWidgets('the header repeats neither the add button nor the segment', (
    tester,
  ) async {
    await _pump(tester, '/today');

    expect(find.byKey(const Key('today-add')), findsNothing);
    expect(find.text('Habits'), findsOneWidget);

    await tester.tap(find.text('Tasks'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('today-add')), findsNothing);
    expect(find.text('Add task'), findsOneWidget);
  });

  testWidgets('jar icon pushes the Task Jar page', (tester) async {
    final router = await _pump(tester, '/today?tab=tasks');

    await tester.tap(find.byKey(const Key('today-jar')));
    await tester.pumpAndSettle();

    expect(_location(router), '/today/jar');
    expect(find.byType(TaskJar), findsOneWidget);
    expect(find.text('Jar 1'), findsOneWidget);
    expect(find.text('Current jar'), findsNothing);
    expect(find.text('0%'), findsNothing);
  });
}
