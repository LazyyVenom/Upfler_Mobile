import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/near/near_routes.dart';
import 'package:upfler_mobile/features/near/widgets/near_link.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_chip.dart';

import '../../support/fake_responder_adapter.dart';
import '../social/support/social_test_support.dart';

const _pune = {
  'id': 1,
  'name': 'Pune',
  'region': 'Maharashtra',
  'country_code': 'IN',
};
const _run = {'id': 'h1', 'name': 'Morning Run'};
const _read = {'id': 'h2', 'name': 'Reading'};
const _on = {
  'enabled': true,
  'adult_confirmed': true,
  'eligible_on': null,
  'city': _pune,
};
const _off = {
  'enabled': false,
  'adult_confirmed': false,
  'eligible_on': null,
  'city': null,
};

const _asha = {
  'username': 'asha',
  'name': 'Asha',
  'avatar_url': null,
  'streak': 12,
  'logged_today': true,
  'habits': [_run, _read],
  'you_follow': false,
  'follows_you': false,
};

FakeResponderAdapter _adapter({
  Map<String, Object?> settings = _on,
  List<Object?> habits = const [_run, _read],
  List<Object?> people = const [_asha],
  int saveStatus = 200,
  Map<String, Object?> count = const {'enabled': true, 'count': 3},
}) => FakeResponderAdapter((options) {
  final path = options.path;
  if (path == '/near/me') {
    return switch (options.method) {
      'PUT' =>
        saveStatus == 200
            ? (200, _on)
            : (saveStatus, {'detail': 'This is only for people 18 and over'}),
      'DELETE' => (204, null),
      _ => (200, settings),
    };
  }
  if (path == '/near/cities') return (200, [_pune]);
  if (path == '/near/people') {
    return (
      200,
      {
        'city': _pune,
        'habits': habits,
        'sections': [
          if (people.isNotEmpty) {'kind': 'same_city', 'people': people},
        ],
      },
    );
  }
  if (path.startsWith('/near/habits/')) return (200, count);
  if (path == '/habits/templates') return (200, pageJson(const []));
  return (204, null);
});

Future<void> _pump(
  WidgetTester tester,
  FakeResponderAdapter adapter, {
  String location = '/near',
  Widget? home,
}) async {
  await pumpSocialApp(
    tester,
    adapter: adapter,
    location: home == null ? location : '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => Scaffold(body: home ?? const Text('HOME')),
        routes: [nearRoute()],
      ),
    ],
  );
  await tester.pumpAndSettle();
}

UiButton _button(WidgetTester tester, String label) =>
    tester.widget<UiButton>(find.widgetWithText(UiButton, label));

Future<void> _pickBirthDateAndCity(WidgetTester tester) async {
  await tester.tap(find.text('Choose'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('OK'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Search your city'));
  await tester.pumpAndSettle();
  await tester.enterText(find.byType(EditableText).last, 'poona');
  await tester.pump(const Duration(milliseconds: 300));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Pune, Maharashtra, India'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('turns on with a birth date and a city', (tester) async {
    final adapter = _adapter(settings: _off);
    await _pump(tester, adapter);
    expect(_button(tester, 'Turn on').onPressed, isNull);

    await _pickBirthDateAndCity(tester);
    await tester.tap(find.text('Turn on'));
    await tester.pumpAndSettle();

    final saved = adapter.requests.firstWhere((r) => r.method == 'PUT');
    final body = saved.data as Map<String, dynamic>;
    expect(body['city_id'], 1);
    expect(body['birth_date'], matches(r'^\d{4}-01-01$'));
    expect(find.text('Near you · Pune'), findsOneWidget);
    expect(find.text('Asha'), findsOneWidget);
  });

  testWidgets('shows why someone under 18 is refused', (tester) async {
    await _pump(tester, _adapter(settings: _off, saveStatus: 403));
    await _pickBirthDateAndCity(tester);
    await tester.tap(find.text('Turn on'));
    await tester.pumpAndSettle();
    expect(find.text('This is only for people 18 and over'), findsOneWidget);
  });

  testWidgets('hides the form until someone turns 18', (tester) async {
    await _pump(
      tester,
      _adapter(settings: {..._off, 'eligible_on': '2999-01-01'}),
    );
    expect(find.text('Turn on'), findsNothing);
    expect(find.text('This is only for people 18 and over'), findsOneWidget);
  });

  testWidgets('lists people and follows them', (tester) async {
    final adapter = _adapter();
    await _pump(tester, adapter);
    expect(find.text('Same habits in Pune'), findsOneWidget);
    expect(find.text('Morning Run, Reading'), findsOneWidget);
    expect(find.text('Done today'), findsOneWidget);

    await tester.tap(find.text('Follow'));
    await tester.pumpAndSettle();

    expect(adapter.requests.last.path, '/users/me/following/asha');
    expect(find.text('Following'), findsOneWidget);
  });

  testWidgets('filters by habit', (tester) async {
    final adapter = _adapter();
    await _pump(tester, adapter);
    await tester.tap(find.widgetWithText(UiChip, 'Reading'));
    await tester.pumpAndSettle();
    expect(adapter.requests.last.queryParameters['habit_id'], 'h2');
  });

  testWidgets('goes back to all when the habit is not mine', (tester) async {
    final adapter = _adapter();
    await _pump(tester, adapter, location: '/near?habit=other');
    expect(adapter.requests.last.queryParameters, isEmpty);
    final all = tester.widget<UiChip>(find.widgetWithText(UiChip, 'All'));
    expect(all.selected, isTrue);
  });

  testWidgets('empty states say what to do next', (tester) async {
    await _pump(tester, _adapter(people: const []));
    expect(find.text("You're the first here"), findsOneWidget);
    expect(find.text('Share UpFler'), findsOneWidget);
  });

  testWidgets('asks for a public habit when there is none', (tester) async {
    await _pump(tester, _adapter(habits: const [], people: const []));
    expect(find.text('Add a public habit to find people'), findsOneWidget);
  });

  testWidgets('turns off from settings', (tester) async {
    final adapter = _adapter();
    await _pump(tester, adapter);
    await tester.tap(find.bySemanticsLabel('Near you settings'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Turn off'));
    await tester.pumpAndSettle();
    expect(adapter.requests.where((r) => r.method == 'DELETE'), hasLength(1));
    expect(find.text('Turn on'), findsOneWidget);
    expect(find.text('Birth date'), findsNothing);
  });

  for (final (count, label) in [
    ({'enabled': true, 'count': 3}, '3 people near you do this'),
    ({'enabled': true, 'count': 1}, '1 person near you does this'),
    ({'enabled': false, 'count': 0}, 'Find people near you'),
  ]) {
    testWidgets('habit link says "$label"', (tester) async {
      await _pump(
        tester,
        _adapter(count: count),
        home: const NearHabitLink(templateId: 'h1'),
      );
      expect(find.text(label), findsOneWidget);
    });
  }

  testWidgets('habit link hides when nobody is near', (tester) async {
    await _pump(
      tester,
      _adapter(count: const {'enabled': true, 'count': 0}),
      home: const NearHabitLink(templateId: 'h1'),
    );
    expect(find.byType(NearLink), findsNothing);
  });
}
