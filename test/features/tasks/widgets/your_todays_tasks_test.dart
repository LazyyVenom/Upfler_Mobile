import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/tasks/widgets/your_todays_tasks.dart';
import 'package:upfler_mobile/shared/theme/accents.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/utils/clock.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

import '../../auth/auth_fonts.dart';
import '../../../support/fake_responder_adapter.dart';
import '../../../support/test_app.dart';

Map<String, dynamic> _taskJson(String id, String title, {String? endTime}) => {
  'id': id,
  'title': title,
  'completed': false,
  'publishing_type': 'PRIVATE',
  'end_time': endTime,
  'created_at': '2026-10-14T09:00:00Z',
  'completed_at': null,
  'rewards': null,
};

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
      child: MaterialApp.router(
        theme: themeFor(Brightness.light, AccentId.indigo),
        routerConfig: GoRouter(
          routes: [
            GoRoute(
              path: '/',
              builder: (context, state) => const UiToastHost(
                child: Scaffold(
                  body: SingleChildScrollView(child: YourTodaysTasks()),
                ),
              ),
            ),
            GoRoute(
              path: '/tasks',
              builder: (context, state) =>
                  const Scaffold(body: Text('Tasks page')),
            ),
          ],
        ),
      ),
    ),
  );
  await tester.pump();
  await tester.pump();
}

final _now = DateTime.utc(2026, 10, 14, 12);

void main() {
  useAuthFonts();

  testWidgets('lists only today and overdue tasks', (tester) async {
    final now = _now;
    final today = now.toIso8601String();
    final overdue = now.subtract(const Duration(days: 3)).toIso8601String();
    final future = now.add(const Duration(days: 9)).toIso8601String();
    final adapter = FakeResponderAdapter(
      (_) => (
        200,
        {
          'items': [
            _taskJson('a', 'Due today', endTime: today),
            _taskJson('b', 'Late one', endTime: overdue),
            _taskJson('c', 'Far away', endTime: future),
          ],
          'total': 3,
          'page': 1,
          'size': 100,
          'pages': 1,
        },
      ),
    );
    await _pump(tester, adapter);
    await tester.pumpAndSettle();

    expect(find.text("Today's Tasks"), findsOneWidget);
    expect(find.text('Due today'), findsOneWidget);
    expect(find.text('Late one'), findsOneWidget);
    expect(find.text('Far away'), findsNothing);
  });

  testWidgets('long home task title wraps to two lines at 402dp', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(402 * 3, 874 * 3);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    const title =
        'File tax documents for the accountant before the April filing deadline';
    final adapter = FakeResponderAdapter(
      (_) => (
        200,
        {
          'items': [_taskJson('a', title, endTime: '2026-01-05T09:00:00Z')],
          'total': 1,
          'page': 1,
          'size': 100,
          'pages': 1,
        },
      ),
    );
    await _pump(tester, adapter);
    await tester.pumpAndSettle();

    final paragraph = tester.renderObject<RenderParagraph>(find.text(title));
    final lines = TextPainter(
      text: paragraph.text,
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: paragraph.size.width);
    expect(lines.computeLineMetrics(), hasLength(2));
    expect(paragraph.didExceedMaxLines, isFalse);
  });

  testWidgets('shows the all clear state when nothing is due', (tester) async {
    final adapter = FakeResponderAdapter(
      (_) => (
        200,
        {
          'items': <Map<String, dynamic>>[],
          'total': 0,
          'page': 1,
          'size': 100,
          'pages': 1,
        },
      ),
    );
    await _pump(tester, adapter);
    await tester.pumpAndSettle();

    expect(find.text('All clear for today'), findsOneWidget);
  });

  testWidgets('quick add creates a private task', (tester) async {
    final adapter = FakeResponderAdapter((options) {
      if (options.method == 'POST') {
        return (201, _taskJson('new', 'Water plants'));
      }
      return (
        200,
        {
          'items': <Map<String, dynamic>>[],
          'total': 0,
          'page': 1,
          'size': 100,
          'pages': 1,
        },
      );
    });
    await _pump(tester, adapter);
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'Water plants');
    await tester.pump();
    await tester.tap(
      find.byWidgetPredicate(
        (widget) => widget is UiButton && widget.semanticLabel == 'Add task',
      ),
    );
    await tester.pumpAndSettle();

    final post = adapter.requests.firstWhere((r) => r.method == 'POST');
    expect(post.data, {
      'title': 'Water plants',
      'completed': false,
      'publishing_type': 'PRIVATE',
      'end_time': null,
    });
  });

  testWidgets('edit icon navigates to the tasks page', (tester) async {
    final adapter = FakeResponderAdapter(
      (_) => (
        200,
        {
          'items': <Map<String, dynamic>>[],
          'total': 0,
          'page': 1,
          'size': 100,
          'pages': 1,
        },
      ),
    );
    await _pump(tester, adapter);
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Edit'));
    await tester.pumpAndSettle();

    expect(find.text('Tasks page'), findsOneWidget);
  });
}
