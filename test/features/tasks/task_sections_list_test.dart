import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/tasks/models/task.dart';
import 'package:upfler_mobile/features/tasks/widgets/task_sections_list.dart';
import 'package:upfler_mobile/shared/theme/accents.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/utils/clock.dart';
import 'package:upfler_mobile/shared/widgets/ui_badge.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

import '../../support/fake_responder_adapter.dart';
import '../../support/test_app.dart';
import '../../support/two_line_title.dart';
import '../auth/auth_fonts.dart';

final _now = DateTime.utc(2026, 10, 21, 12);

Task _task(
  String id, {
  bool completed = false,
  DateTime? endTime,
  DateTime? createdAt,
  DateTime? completedAt,
}) => Task(
  id: id,
  title: id,
  completed: completed,
  endTime: endTime,
  createdAt: createdAt ?? DateTime.utc(2026, 10, 1),
  completedAt: completedAt,
);

Map<String, dynamic> _taskJson(
  String id,
  String title, {
  bool completed = false,
  String? endTime,
  String? completedAt,
}) => {
  'id': id,
  'title': title,
  'completed': completed,
  'publishing_type': 'PRIVATE',
  'end_time': endTime,
  'created_at': '2026-10-01T09:00:00Z',
  'completed_at': completedAt,
  'rewards': null,
};

Map<String, dynamic> _page(List<Map<String, dynamic>> items) => {
  'items': items,
  'total': items.length,
  'page': 1,
  'size': 100,
  'pages': 1,
};

FakeResponderAdapter _adapter(
  List<Map<String, dynamic>> tasks, {
  Map<String, dynamic>? patched,
}) {
  return FakeResponderAdapter((options) {
    if (options.method == 'PATCH') return (200, patched);
    if (options.method == 'DELETE') return (204, null);
    if (options.path == '/tasks/me/stats') {
      return (
        200,
        {
          'completed_total': tasks.where((t) => t['completed'] == true).length,
          'open_total': tasks.where((t) => t['completed'] != true).length,
        },
      );
    }
    return (200, _page(tasks));
  });
}

Future<void> _pump(WidgetTester tester, FakeResponderAdapter adapter) async {
  final overrides = await testOverrides(adapter: adapter);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        ...overrides,
        currentUsernameProvider.overrideWithValue('anubhav'),
        profileTimeZoneProvider.overrideWithValue('UTC'),
        clockProvider.overrideWithValue(() => _now),
      ],
      child: MaterialApp(
        theme: themeFor(Brightness.light, AccentId.indigo),
        home: const UiToastHost(
          child: Scaffold(
            body: SingleChildScrollView(child: TaskSectionsList()),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  group('sectionTasks', () {
    test('assigns overdue, due today and undated tasks to Today', () {
      final sections = sectionTasks(
        [
          _task('undated', createdAt: DateTime.utc(2026, 10, 2)),
          _task('due-today', endTime: DateTime.utc(2026, 10, 21, 23)),
          _task('overdue', endTime: DateTime.utc(2026, 10, 19, 23)),
          _task('later', endTime: DateTime.utc(2026, 10, 30, 23)),
          _task('soon', endTime: DateTime.utc(2026, 10, 22, 23)),
          _task(
            'done-old',
            completed: true,
            endTime: DateTime.utc(2026, 10, 19, 23),
            completedAt: DateTime.utc(2026, 10, 19, 8),
          ),
          _task(
            'done-new',
            completed: true,
            completedAt: DateTime.utc(2026, 10, 21, 8),
          ),
        ],
        'UTC',
        _now,
      );

      expect(sections.today.map((t) => t.id), [
        'overdue',
        'due-today',
        'undated',
      ]);
      expect(sections.upcoming.map((t) => t.id), ['soon', 'later']);
      expect(sections.done.map((t) => t.id), ['done-new', 'done-old']);
    });

    test('stats line counts today and this week', () {
      final tasks = [
        _task('open'),
        _task(
          'done-today',
          completed: true,
          completedAt: DateTime.utc(2026, 10, 21, 8),
        ),
        _task(
          'done-monday',
          completed: true,
          completedAt: DateTime.utc(2026, 10, 19, 8),
        ),
        _task(
          'done-last-week',
          completed: true,
          completedAt: DateTime.utc(2026, 10, 18, 8),
        ),
      ];
      final line = taskStatsLine(
        tasks,
        sectionTasks(tasks, 'UTC', _now),
        'UTC',
        _now,
      );
      expect(line, '1 of 2 done today · 2 this week');
    });
  });

  testWidgets('renders Today, Upcoming and Done with one stats line', (
    tester,
  ) async {
    await _pump(
      tester,
      _adapter([
        _taskJson('a', 'File taxes', endTime: '2026-10-19T23:00:00Z'),
        _taskJson('b', 'Renew passport', endTime: '2026-10-26T23:00:00Z'),
        _taskJson(
          'c',
          'Pay rent',
          completed: true,
          completedAt: '2026-10-21T08:00:00Z',
        ),
      ]),
    );

    expect(find.text('1 of 2 done today · 1 this week'), findsOneWidget);
    for (final label in ['Today', 'Upcoming', 'Done']) {
      expect(find.text(label), findsOneWidget);
    }
    expect(find.text('Overdue (Oct 19)'), findsOneWidget);
    final today = tester.getTopLeft(find.text('Today')).dy;
    final upcoming = tester.getTopLeft(find.text('Upcoming')).dy;
    final done = tester.getTopLeft(find.text('Done')).dy;
    expect(
      tester.getTopLeft(find.text('File taxes')).dy,
      inExclusiveRange(today, upcoming),
    );
    expect(
      tester.getTopLeft(find.text('Renew passport')).dy,
      inExclusiveRange(upcoming, done),
    );
    expect(find.text('Pay rent'), findsNothing);

    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(find.text('Pay rent')).dy, greaterThan(done));
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    expect(find.text('Pay rent'), findsNothing);
  });

  testWidgets('swiping right completes a task', (tester) async {
    final adapter = _adapter(
      [_taskJson('a', 'File taxes')],
      patched: _taskJson(
        'a',
        'File taxes',
        completed: true,
        completedAt: '2026-10-21T11:00:00Z',
      ),
    );
    await _pump(tester, adapter);

    await tester.fling(find.text('File taxes'), const Offset(400, 0), 2000);
    await tester.pumpAndSettle();

    final patch = adapter.requests.firstWhere((r) => r.method == 'PATCH');
    expect(patch.path, '/tasks/a');
    expect(patch.data, {'completed': true});
    expect(find.text('File taxes'), findsNothing);
    expect(find.text('1 of 1 done today · 1 this week'), findsOneWidget);
  });

  testWidgets('swipe-complete still syncs XP after the row moves to Done', (
    tester,
  ) async {
    final adapter = _adapter(
      [_taskJson('a', 'File taxes')],
      patched: {
        ..._taskJson(
          'a',
          'File taxes',
          completed: true,
          completedAt: '2026-10-21T11:00:00Z',
        ),
        'rewards': {
          'xp': 10,
          'treats': 1,
          'pet_xp': 0,
          'leveled_up': false,
          'new_level': null,
        },
      },
    );
    await _pump(tester, adapter);
    final before = adapter.requests.where((r) => r.path == '/pets/me').length;

    await tester.fling(find.text('File taxes'), const Offset(400, 0), 2000);
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
    expect(find.text('File taxes'), findsNothing);

    expect(
      adapter.requests.where((r) => r.path == '/pets/me').length,
      greaterThan(before),
    );
    expect(find.text('+10 XP'), findsOneWidget);
    await tester.pumpAndSettle();
  });

  List<RecordedRequest> deletes(FakeResponderAdapter adapter) =>
      adapter.requests.where((r) => r.method == 'DELETE').toList();

  Future<FakeResponderAdapter> pumpTwoAndSwipeLeft(WidgetTester tester) async {
    final adapter = _adapter([
      _taskJson('a', 'File taxes'),
      _taskJson('b', 'Renew passport'),
    ]);
    await _pump(tester, adapter);
    await tester.fling(find.text('File taxes'), const Offset(-400, 0), 2000);
    await tester.pumpAndSettle();
    return adapter;
  }

  testWidgets('swiping left hides the row without deleting yet', (
    tester,
  ) async {
    final adapter = await pumpTwoAndSwipeLeft(tester);

    expect(find.text('File taxes'), findsNothing);
    expect(find.text('Renew passport'), findsOneWidget);
    expect(find.text('Undo'), findsOneWidget);
    expect(deletes(adapter), isEmpty);

    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
  });

  testWidgets('Undo restores the row and never deletes', (tester) async {
    final adapter = await pumpTwoAndSwipeLeft(tester);

    await tester.tap(find.text('Undo'));
    await tester.pump();
    expect(find.text('File taxes'), findsOneWidget);

    await tester.pump(const Duration(seconds: 6));
    await tester.pumpAndSettle();
    expect(deletes(adapter), isEmpty);
    expect(find.text('File taxes'), findsOneWidget);
  });

  testWidgets('delete is sent once after the undo window', (tester) async {
    final adapter = await pumpTwoAndSwipeLeft(tester);

    await tester.pump(const Duration(seconds: 3));
    expect(deletes(adapter), isEmpty);
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(deletes(adapter).map((r) => r.path), ['/tasks/a']);
    expect(find.text('File taxes'), findsNothing);
    expect(find.text('Renew passport'), findsOneWidget);
  });

  testWidgets('the Delete accessibility action uses the undo path', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    final adapter = _adapter([_taskJson('a', 'File taxes')]);
    await _pump(tester, adapter);

    tester.semantics.performAction(
      find.semantics.byLabel(RegExp('File taxes')),
      SemanticsAction.customAction,
      args: CustomSemanticsAction.getIdentifier(
        const CustomSemanticsAction(label: 'Delete'),
      ),
    );
    await tester.pump();

    expect(find.text('File taxes'), findsNothing);
    expect(find.text('Undo'), findsOneWidget);
    expect(deletes(adapter), isEmpty);

    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
    expect(deletes(adapter), hasLength(1));
    handle.dispose();
  });

  testWidgets('Done is collapsed, expands to 20 and Show all reveals the rest', (
    tester,
  ) async {
    await _pump(
      tester,
      _adapter([
        for (var i = 0; i < 50; i++)
          _taskJson(
            'd$i',
            'Finished ${i.toString().padLeft(2, '0')}',
            completed: true,
            completedAt:
                '2026-10-${(1 + i ~/ 24).toString().padLeft(2, '0')}T${(i % 24).toString().padLeft(2, '0')}:00:00Z',
          ),
      ]),
    );

    expect(find.text('50'), findsOneWidget);
    expect(find.textContaining('Finished'), findsNothing);

    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    final list = find.byType(Scrollable).first;
    await tester.dragUntilVisible(
      find.text('Show all'),
      list,
      const Offset(0, -300),
    );
    expect(find.text('Show all'), findsOneWidget);
    final built = find.textContaining('Finished').evaluate().length;
    expect(built, lessThanOrEqualTo(20));

    await tester.tap(find.text('Show all'));
    await tester.pumpAndSettle();
    expect(find.text('Show all'), findsNothing);
    await tester.dragUntilVisible(
      find.text('Finished 00'),
      list,
      const Offset(0, -300),
    );
    expect(find.text('Finished 00'), findsOneWidget);
  });

  testWidgets('tapping a row opens the edit sheet', (tester) async {
    await _pump(tester, _adapter([_taskJson('a', 'File taxes')]));

    await tester.tap(find.text('File taxes'));
    await tester.pumpAndSettle();

    expect(find.text('Edit Task'), findsOneWidget);
  });

  testWidgets('no tasks shows the empty state without sections', (
    tester,
  ) async {
    await _pump(tester, _adapter([]));

    expect(find.byKey(const Key('tasks-empty')), findsOneWidget);
    expect(find.text('No tasks yet'), findsOneWidget);
    expect(find.text('Add task'), findsOneWidget);
    expect(find.text('Upcoming'), findsNothing);
    expect(find.textContaining('this week'), findsNothing);
  });

  group('at 402dp phone width', () {
    useAuthFonts();

    const longTitle =
        'File tax documents for the accountant before the April filing deadline';

    testWidgets('long title wraps and the due badge stays on screen', (
      tester,
    ) async {
      usePhone402Viewport(tester);
      await _pump(
        tester,
        _adapter([_taskJson('a', longTitle, endTime: '2026-10-19T23:00:00Z')]),
      );

      expectTwoLineTitle(tester, longTitle);
      final badge = tester.getRect(
        find.widgetWithText(UiBadge, 'Overdue (Oct 19)'),
      );
      expect(badge.right, lessThanOrEqualTo(402));
    });
  });
}
