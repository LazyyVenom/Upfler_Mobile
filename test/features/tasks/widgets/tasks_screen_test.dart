import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/tasks/screens/tasks_screen.dart';
import 'package:upfler_mobile/features/tasks/widgets/task_jar.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/theme/accents.dart';
import 'package:upfler_mobile/shared/utils/clock.dart';
import 'package:upfler_mobile/shared/utils/dates.dart';
import 'package:upfler_mobile/shared/widgets/ui_badge.dart';
import 'package:upfler_mobile/shared/widgets/ui_checkbox.dart';
import 'package:upfler_mobile/shared/widgets/ui_menu.dart';
import 'package:upfler_mobile/shared/widgets/ui_tabs.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

import '../../auth/auth_fonts.dart';
import '../../../support/fake_responder_adapter.dart';
import '../../../support/test_app.dart';

const _due = '2026-01-05T09:00:00Z';

final _now = DateTime.utc(2026, 10, 18, 12);

Map<String, dynamic> _taskJson(
  String id,
  String title, {
  bool completed = false,
  String? endTime,
  Object? rewards,
}) => {
  'id': id,
  'title': title,
  'completed': completed,
  'publishing_type': 'PRIVATE',
  'end_time': endTime,
  'created_at': '2026-01-05T09:00:00Z',
  'completed_at': completed ? '2026-01-05T10:00:00Z' : null,
  'rewards': rewards,
};

Map<String, dynamic> _page(List<Map<String, dynamic>> items) => {
  'items': items,
  'total': items.length,
  'page': 1,
  'size': 100,
  'pages': 1,
};

Future<void> _pumpScreen(
  WidgetTester tester,
  FakeResponderAdapter adapter,
) async {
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
        home: const UiToastHost(child: TasksScreen()),
      ),
    ),
  );
  await tester.pump();
  await tester.pump();
}

void main() {
  testWidgets('shows a loading state and then the task list', (tester) async {
    final adapter = FakeResponderAdapter((options) {
      if (options.path == '/tasks/me/stats') {
        return (200, {'completed_total': 1, 'open_total': 1});
      }
      return (
        200,
        _page([
          _taskJson('a', 'Write report', endTime: _due),
          _taskJson('b', 'Read book', completed: true),
        ]),
      );
    });
    await _pumpScreen(tester, adapter);
    expect(find.text('Loading tasks...'), findsOneWidget);

    await tester.pumpAndSettle();

    expect(find.text('Write report'), findsOneWidget);
    expect(find.text('Read book'), findsOneWidget);
    expect(find.text('Loading tasks...'), findsNothing);
    expect(find.text('Overdue (Jan 5)'), findsOneWidget);
    expect(find.text('Tasks Overview'), findsOneWidget);
    expect(find.text('Jar #1 Active'), findsOneWidget);
  });

  testWidgets('filter tabs narrow the list and show the empty state', (
    tester,
  ) async {
    final adapter = FakeResponderAdapter((options) {
      if (options.path == '/tasks/me/stats') {
        return (200, {'completed_total': 1, 'open_total': 1});
      }
      return (
        200,
        _page([
          _taskJson('a', 'Write report'),
          _taskJson('b', 'Read book', completed: true),
        ]),
      );
    });
    await _pumpScreen(tester, adapter);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Completed'));
    await tester.pumpAndSettle();
    expect(find.text('Read book'), findsOneWidget);
    expect(find.text('Write report'), findsNothing);

    await tester.tap(
      find.descendant(of: find.byType(UiTabs), matching: find.text('Today')),
    );
    await tester.pumpAndSettle();
    expect(find.text('No tasks today'), findsOneWidget);
  });

  testWidgets('completing a task patches it and announces rewards', (
    tester,
  ) async {
    final adapter = FakeResponderAdapter((options) {
      if (options.method == 'PATCH') {
        return (
          200,
          _taskJson(
            'a',
            'Write report',
            completed: true,
            rewards: {
              'xp': 10,
              'treats': 2,
              'pet_xp': 0,
              'chest_tier': null,
              'leveled_up': false,
              'new_level': null,
            },
          ),
        );
      }
      if (options.path == '/tasks/me/stats') {
        return (200, {'completed_total': 0, 'open_total': 1});
      }
      return (200, _page([_taskJson('a', 'Write report')]));
    });
    await _pumpScreen(tester, adapter);
    await tester.pumpAndSettle();

    await tester.tap(find.byType(UiCheckbox).first);
    await tester.pump();
    await tester.pumpAndSettle();

    final patch = adapter.requests.firstWhere((r) => r.method == 'PATCH');
    expect(patch.path, '/tasks/a');
    expect(patch.data, {'completed': true});
    expect(find.text('+10 XP'), findsOneWidget);
    expect(find.text('+2 treats'), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
  });

  testWidgets('a failed toggle shows an error toast and rolls back', (
    tester,
  ) async {
    final adapter = FakeResponderAdapter((options) {
      if (options.method == 'PATCH') {
        return (500, {'detail': 'Server is busy'});
      }
      if (options.path == '/tasks/me/stats') {
        return (200, {'completed_total': 0, 'open_total': 1});
      }
      return (200, _page([_taskJson('a', 'Write report')]));
    });
    await _pumpScreen(tester, adapter);
    await tester.pumpAndSettle();

    await tester.tap(find.byType(UiCheckbox).first);
    await tester.pumpAndSettle();

    expect(find.text('Server is busy'), findsOneWidget);
    final checkbox = tester.widget<UiCheckbox>(find.byType(UiCheckbox).first);
    expect(checkbox.value, isFalse);
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
  });

  testWidgets('quick add posts a private task without a due date', (
    tester,
  ) async {
    final adapter = FakeResponderAdapter((options) {
      if (options.method == 'POST') {
        return (201, _taskJson('new', 'Plan week'));
      }
      if (options.path == '/tasks/me/stats') {
        return (200, {'completed_total': 0, 'open_total': 0});
      }
      return (200, _page([]));
    });
    await _pumpScreen(tester, adapter);
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).first, 'Plan week');
    await tester.pump();
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();

    final post = adapter.requests.firstWhere((r) => r.method == 'POST');
    expect(post.path, '/tasks');
    expect(post.data, {
      'title': 'Plan week',
      'completed': false,
      'publishing_type': 'PRIVATE',
      'end_time': null,
    });
    expect(find.text('Plan week'), findsOneWidget);
  });

  testWidgets('edit sheet patches the title through the item menu', (
    tester,
  ) async {
    final adapter = FakeResponderAdapter((options) {
      if (options.method == 'PATCH') {
        return (200, _taskJson('a', 'Renamed'));
      }
      if (options.path == '/tasks/me/stats') {
        return (200, {'completed_total': 0, 'open_total': 1});
      }
      return (200, _page([_taskJson('a', 'Write report')]));
    });
    await _pumpScreen(tester, adapter);
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Task options').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Edit'));
    await tester.pumpAndSettle();
    expect(find.text('Edit Task'), findsOneWidget);

    await tester.enterText(find.byType(TextField).last, 'Renamed');
    await tester.pump();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    final patch = adapter.requests.firstWhere((r) => r.method == 'PATCH');
    expect(patch.path, '/tasks/a');
    expect(patch.data, {
      'title': 'Renamed',
      'publishing_type': 'PRIVATE',
      'end_time': null,
    });
    expect(find.text('Renamed'), findsOneWidget);
  });

  testWidgets('task jar opens the collection sheet', (tester) async {
    final adapter = FakeResponderAdapter((options) {
      if (options.path == '/tasks/me/stats') {
        return (200, {'completed_total': 50, 'open_total': 0});
      }
      return (200, _page([]));
    });
    await _pumpScreen(tester, adapter);
    await tester.pumpAndSettle();

    expect(find.text('Jar #2 Active'), findsOneWidget);
    expect(find.byType(TaskJar), findsOneWidget);
    await tester.tap(find.text('Collection (1)'));
    await tester.pumpAndSettle();
    expect(find.text('Jar Collection'), findsOneWidget);
    expect(find.text('Jar #1'), findsOneWidget);
  });

  testWidgets('public tasks show the globe visibility marker', (tester) async {
    final adapter = FakeResponderAdapter((options) {
      if (options.path == '/tasks/me/stats') {
        return (200, {'completed_total': 0, 'open_total': 1});
      }
      return (
        200,
        _page([
          {..._taskJson('a', 'Share plan'), 'publishing_type': 'PUBLIC'},
        ]),
      );
    });
    await _pumpScreen(tester, adapter);
    await tester.pumpAndSettle();

    expect(find.text('Share plan'), findsOneWidget);
    expect(find.byTooltip('Public'), findsOneWidget);
  });

  testWidgets('quick add sends the due date picked from the due options', (
    tester,
  ) async {
    final adapter = FakeResponderAdapter((options) {
      if (options.method == 'POST') {
        return (201, _taskJson('new', 'Pay rent', endTime: _due));
      }
      if (options.path == '/tasks/me/stats') {
        return (200, {'completed_total': 0, 'open_total': 0});
      }
      return (200, _page([]));
    });
    await _pumpScreen(tester, adapter);
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).first, 'Pay rent');
    await tester.pump();
    await tester.tap(find.bySemanticsLabel('Set due date'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(UiMenuRow, 'Tomorrow'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();

    final post = adapter.requests.firstWhere((r) => r.method == 'POST');
    expect(post.data, containsPair('title', 'Pay rent'));
    final endTime = DateTime.parse(
      (post.data as Map<String, dynamic>)['end_time'] as String,
    );
    final tomorrow = shiftDateKey(todayKey('UTC', now: _now), 1);
    expect(tomorrow, '2026-10-19');
    expect(dateKeyInTimeZone(endTime, 'UTC'), tomorrow);
    expect(
      endTime.isAtSameMomentAs(endOfDayInTimeZone(tomorrow, 'UTC')),
      isTrue,
    );
  });

  group('task row at 402dp phone width', () {
    useAuthFonts();

    const longTitle =
        'File tax documents for the accountant before the April filing deadline';

    Future<void> pumpPhone(
      WidgetTester tester,
      FakeResponderAdapter adapter,
    ) async {
      tester.view.physicalSize = const Size(402 * 3, 874 * 3);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await _pumpScreen(tester, adapter);
      await tester.pumpAndSettle();
    }

    FakeResponderAdapter adapterWith(Map<String, dynamic> task) {
      return FakeResponderAdapter((options) {
        if (options.path == '/tasks/me/stats') {
          return (200, {'completed_total': 0, 'open_total': 1});
        }
        return (200, _page([task]));
      });
    }

    testWidgets('long title wraps to two lines instead of truncating', (
      tester,
    ) async {
      await pumpPhone(
        tester,
        adapterWith(_taskJson('a', longTitle, endTime: _due)),
      );

      final paragraph = tester.renderObject<RenderParagraph>(
        find.text(longTitle),
      );
      final lines = TextPainter(
        text: paragraph.text,
        textDirection: TextDirection.ltr,
      )..layout(maxWidth: paragraph.size.width);
      expect(lines.computeLineMetrics(), hasLength(2));
      expect(paragraph.didExceedMaxLines, isFalse);
    });

    testWidgets('due badge stays visible below the title on a narrow row', (
      tester,
    ) async {
      await pumpPhone(
        tester,
        adapterWith(_taskJson('a', longTitle, endTime: _due)),
      );

      final screenWidth = tester.getSize(find.byType(TasksScreen)).width;
      final badge = tester.getRect(
        find.widgetWithText(UiBadge, 'Overdue (Jan 5)'),
      );
      final title = tester.getRect(find.text(longTitle));
      expect(badge.width, greaterThan(0));
      expect(badge.left, greaterThanOrEqualTo(0));
      expect(badge.right, lessThanOrEqualTo(screenWidth));
      expect(badge.top, greaterThanOrEqualTo(title.bottom));
    });

    testWidgets('title uses the full row width beside the checkbox', (
      tester,
    ) async {
      await pumpPhone(
        tester,
        adapterWith(_taskJson('a', longTitle, endTime: _due)),
      );

      final checkbox = tester.getRect(find.byType(UiCheckbox));
      final title = tester.getRect(find.text(longTitle));
      final options = tester.getRect(find.byTooltip('Task options'));
      expect(title.left, closeTo(checkbox.right, 16));
      expect(title.right, lessThanOrEqualTo(options.left));
      expect(title.width, greaterThan(200));
    });
  });
}
