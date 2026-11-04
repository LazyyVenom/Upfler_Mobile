import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/habits/screens/habits_screen.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_log_sheet.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_target_form.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_template_create_sheet.dart';
import 'package:upfler_mobile/shared/utils/dates.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_reward_burst.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

import '../../../support/fake_responder_adapter.dart';
import '../../../support/test_app.dart';

final _today = todayKey('UTC');

final _water = {
  'template_id': 't-water',
  'name': 'Water',
  'value': 2,
  'streak': 3,
  'target_value': 8,
  'unit_name': 'Glasses',
  'unit_abbreviation': 'gl',
  'min_value': 0,
  'target_type': 'DAILY',
  'publishing_type': 'PUBLIC',
};

final _reading = {
  'template_id': 't-read',
  'name': 'Reading',
  'value': 0,
  'streak': 0,
  'target_value': 3,
  'unit_name': 'Pages',
  'unit_abbreviation': 'pg',
  'min_value': 0,
  'target_type': 'WEEKLY',
  'publishing_type': null,
};

final _meditation = {
  'id': 't-med',
  'category_name': 'Mind',
  'name': 'Meditation',
  'icon_url': null,
  'habit_type': 'POSITIVE',
  'unit_name': 'Minutes',
  'unit_abbreviation': 'min',
};

const _categories = {
  'items': [
    {
      'id': 'cat-mind',
      'name': 'Mind',
      'icon_url': 'https://placehold.co/1.png',
      'description': null,
    },
  ],
  'total': 1,
  'page': 1,
  'size': 100,
  'pages': 1,
};

const _units = [
  {
    'id': 'u-min',
    'name': 'Minutes',
    'abbreviation': 'min',
    'min_value': 0,
    'max_value': 1000,
    'step_size': 1,
  },
];

const _logWithRewards = {
  'id': 'log-new',
  'template_id': 't-water',
  'value': 5,
  'date': '2026-10-14',
  'log_note': null,
  'status': 'INCOMPLETE',
  'logged_at': '2026-10-14T08:30:00Z',
  'rewards': {
    'xp': 10,
    'treats': 0,
    'pet_xp': 0,
    'chest_tier': null,
    'leveled_up': false,
    'new_level': null,
  },
};

Map<String, Object?> _page(List<Object?> items) => {
  'items': items,
  'total': items.length,
  'page': 1,
  'size': 50,
  'pages': 1,
};

FakeResponderAdapter _adapter({
  List<Object?> habits = const [],
  List<Object?> logs = const [],
  List<Object?> templates = const [],
  int habitsStatus = 200,
}) {
  return FakeResponderAdapter((options) {
    final path = options.path;
    final method = options.method;
    if (method == 'GET' && path == '/habits/me') {
      return (habitsStatus, habitsStatus == 200 ? habits : null);
    }
    if (method == 'GET' && path == '/habits/logs') return (200, logs);
    if (method == 'GET' && path == '/habits/templates') {
      return (200, _page(templates));
    }
    if (method == 'GET' && path == '/habits/templates/me') {
      return (200, _page([]));
    }
    if (method == 'GET' && path == '/categories') return (200, _categories);
    if (method == 'GET' && path == '/habits/units') return (200, _units);
    if (method == 'POST' && path == '/habits/logs') {
      return (200, _logWithRewards);
    }
    if (method == 'POST' && path == '/habits') return (200, null);
    if (method == 'DELETE') return (204, null);
    return (404, {'detail': 'not found: $method $path'});
  });
}

Future<void> _pump(
  WidgetTester tester,
  FakeResponderAdapter adapter, {
  Widget home = const HabitsScreen(),
}) async {
  tester.view.physicalSize = const Size(800, 3000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  final overrides = await testOverrides(adapter: adapter);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        ...overrides,
        currentUsernameProvider.overrideWithValue('anubhav'),
        profileTimeZoneProvider.overrideWithValue('UTC'),
      ],
      child: MaterialApp(
        theme: themeFor(Brightness.light, AccentId.indigo),
        builder: (context, child) => UiToastHost(child: child!),
        home: home,
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> _tapText(WidgetTester tester, String text) async {
  await tester.tap(find.text(text).first);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('shows loading then habits with the count', (tester) async {
    final adapter = _adapter(habits: [_water, _reading]);
    await _pump(tester, adapter);

    expect(find.text('Water'), findsOneWidget);
    expect(find.text('Reading'), findsOneWidget);
    expect(find.text('Habits'), findsOneWidget);
    expect(find.text('2'), findsOneWidget);
    expect(find.text('2/8 gl'), findsOneWidget);
  });

  testWidgets('shows the empty state when there are no habits', (tester) async {
    await _pump(tester, _adapter());

    expect(find.text('0'), findsNothing);
    expect(find.text('No habits found'), findsOneWidget);
  });

  testWidgets('shows the load error with the website fallback copy', (
    tester,
  ) async {
    await _pump(tester, _adapter(habitsStatus: 500));

    expect(find.text('Failed to load habits'), findsOneWidget);
  });

  testWidgets('logs a daily habit with SET and bursts the reward', (
    tester,
  ) async {
    final adapter = _adapter(habits: [_water, _reading]);
    await _pump(tester, adapter);

    await _tapText(tester, 'Log');
    expect(find.text('Log: Water'), findsOneWidget);

    await tester.enterText(
      find
          .descendant(
            of: find.byType(HabitLogForm),
            matching: find.byType(EditableText),
          )
          .first,
      '5',
    );
    await tester.pump();
    await tester.tap(find.text('Submit Progress'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    final post = adapter.requests.firstWhere(
      (r) => r.method == 'POST' && r.path == '/habits/logs',
    );
    expect(post.data, containsPair('mode', 'SET'));
    expect(post.data, containsPair('value', 5.0));
    expect(post.data, containsPair('date', _today));
    expect(
      find.descendant(
        of: find.byType(UiRewardBurst),
        matching: find.text('+10 XP'),
      ),
      findsOneWidget,
    );
    await tester.pumpAndSettle();
  });

  testWidgets('logs a weekly habit with INCREMENT', (tester) async {
    final adapter = _adapter(habits: [_water, _reading]);
    await _pump(tester, adapter);

    await tester.tap(find.text('Log').last);
    await tester.pumpAndSettle();
    expect(find.text('Log: Reading'), findsOneWidget);
    expect(find.text('Add (pg)'), findsOneWidget);

    await tester.enterText(
      find
          .descendant(
            of: find.byType(HabitLogForm),
            matching: find.byType(EditableText),
          )
          .first,
      '1',
    );
    await tester.pump();
    await tester.tap(find.text('Submit Progress'));
    await tester.pumpAndSettle();

    final post = adapter.requests.firstWhere(
      (r) => r.method == 'POST' && r.path == '/habits/logs',
    );
    expect(post.data, containsPair('mode', 'INCREMENT'));
    expect(post.data, containsPair('template_id', 't-read'));
  });

  testWidgets('undo deletes a log from the log sheet', (tester) async {
    final adapter = _adapter(
      habits: [_water],
      logs: [
        {
          'id': 'log-1',
          'template_id': 't-water',
          'date': '2026-10-14',
          'value': 2,
          'status': 'INCOMPLETE',
          'log_note': 'Morning',
          'logged_at': '2026-10-14T08:30:00Z',
        },
      ],
    );
    await _pump(tester, adapter);

    await _tapText(tester, 'Log');
    expect(find.text('Morning'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Delete log'));
    await tester.pumpAndSettle();

    final delete = adapter.requests.firstWhere((r) => r.method == 'DELETE');
    expect(delete.path, '/habits/logs/log-1');
  });

  testWidgets('taking a template posts the target and cadence', (tester) async {
    final adapter = _adapter(habits: [_water], templates: [_meditation]);
    await _pump(tester, adapter);

    await _tapText(tester, 'Meditation');
    expect(find.text('Add to My Habits'), findsOneWidget);

    final cancel = find.widgetWithText(UiButton, 'Cancel');
    final add = find.widgetWithText(UiButton, 'Add to My Habits');
    expect(tester.getSize(cancel).width, tester.getSize(add).width);
    expect(
      (tester.getSize(cancel).height - tester.getSize(add).height).abs(),
      lessThanOrEqualTo(2),
    );
    expect(
      tester.getTopLeft(add).dx - tester.getTopRight(cancel).dx,
      UiSpace.s3,
    );
    final labelStyles = {
      for (final label in ['Target', 'Cadence', 'Visibility'])
        tester.widget<Text>(find.textContaining(label).first).style?.fontSize,
    };
    expect(labelStyles, hasLength(1));

    await tester.enterText(
      find
          .descendant(
            of: find.byType(HabitTargetForm),
            matching: find.byType(EditableText),
          )
          .first,
      '10',
    );
    await tester.pump();
    await tester.pump();
    await tester.tap(find.text('Add to My Habits'));
    await tester.pumpAndSettle();

    final post = adapter.requests.firstWhere(
      (r) => r.method == 'POST' && r.path == '/habits',
    );
    expect(post.data, {
      'template_id': 't-med',
      'target_value': 10.0,
      'target_type': 'DAILY',
      'publishing_type': 'PUBLIC',
    });
  });

  testWidgets('create template sheet validates before calling the API', (
    tester,
  ) async {
    final adapter = _adapter();
    await _pump(
      tester,
      adapter,
      home: Scaffold(
        body: Consumer(
          builder: (context, ref, _) => Center(
            child: TextButton(
              onPressed: () => showHabitTemplateCreateSheet(context),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );

    await _tapText(tester, 'open');
    expect(find.text('Create Habit Template'), findsOneWidget);
    expect(find.text('Name'), findsOneWidget);
    expect(find.text('Category'), findsOneWidget);
    expect(find.text('Habit Type'), findsOneWidget);
    expect(find.text('Unit'), findsOneWidget);
    expect(find.text('Name:'), findsNothing);
    final cancel = find.ancestor(
      of: find.text('Cancel'),
      matching: find.byType(UiButton),
    );
    final create = find.ancestor(
      of: find.text('Create'),
      matching: find.byType(UiButton),
    );
    expect(tester.getSize(cancel), tester.getSize(create));

    await tester.tap(find.text('Create'));
    await tester.pumpAndSettle();
    expect(find.text('Name is required'), findsOneWidget);
    expect(adapter.requests.where((r) => r.method == 'POST'), isEmpty);
  });

  testWidgets('create template reports the first missing field', (
    tester,
  ) async {
    final adapter = _adapter();
    await _pump(
      tester,
      adapter,
      home: const Scaffold(
        body: HabitTemplateCreateForm(onCreated: _noop, onCancel: _noop),
      ),
    );

    await tester.enterText(
      find
          .descendant(
            of: find.byType(HabitTemplateCreateForm),
            matching: find.byType(EditableText),
          )
          .first,
      'Walk',
    );
    await tester.pump();
    await tester.tap(find.text('Create'));
    await tester.pumpAndSettle();

    expect(find.text('Category is required'), findsOneWidget);
    expect(adapter.requests.where((r) => r.method == 'POST'), isEmpty);
  });
}

void _noop() {}
