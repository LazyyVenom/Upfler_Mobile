import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/tasks/widgets/task_sheet.dart';
import 'package:upfler_mobile/shared/layout/create_sheet.dart';
import 'package:upfler_mobile/shared/theme/app_theme.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';

Future<GoRouter> _pump(WidgetTester tester) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = const Size(390, 844);
  addTearDown(tester.view.reset);
  final router = GoRouter(
    initialLocation: '/feed',
    routes: [
      GoRoute(
        path: '/feed',
        builder: (context, state) => Scaffold(
          body: Center(
            child: TextButton(
              onPressed: () => showCreateSheet(context),
              child: const Text('open'),
            ),
          ),
        ),
      ),
      GoRoute(
        path: '/today',
        builder: (context, state) =>
            Scaffold(body: Text('today ${state.uri.queryParameters['tab']}')),
        routes: [
          GoRoute(
            path: 'templates',
            builder: (context, state) =>
                const Scaffold(body: Text('templates page')),
          ),
        ],
      ),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    ProviderScope(
      child: MaterialApp.router(
        theme: buildAppTheme(UiColors.light(), Brightness.light),
        routerConfig: router,
      ),
    ),
  );
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
  return router;
}

void main() {
  testWidgets('shows the five create rows', (tester) async {
    await _pump(tester);
    for (final title in [
      'New task',
      'New habit',
      'New goal',
      'New post',
      'New learning',
    ]) {
      expect(find.text(title), findsOneWidget);
    }
    expect(find.text('Start focus'), findsNothing);
  });

  testWidgets('New task opens the task sheet', (tester) async {
    await _pump(tester);
    await tester.tap(find.text('New task'));
    await tester.pumpAndSettle();
    expect(find.byType(TaskForm), findsOneWidget);
  });

  testWidgets('New habit pushes the templates page', (tester) async {
    final router = await _pump(tester);
    await tester.tap(find.text('New habit'));
    await tester.pumpAndSettle();
    expect(router.state.uri.path, '/today/templates');
    expect(find.text('templates page'), findsOneWidget);
  });

  testWidgets('title and rows share the same horizontal margin', (
    tester,
  ) async {
    await _pump(tester);
    final titleLeft = tester.getTopLeft(find.text('Create')).dx;
    final group = tester.getRect(
      find.ancestor(
        of: find.text('New task'),
        matching: find.byType(ClipRRect),
      ),
    );
    expect(titleLeft, 16);
    expect(group.left, 16);
    expect(group.right, 390 - 16);
    final row = tester.getSize(
      find
          .ancestor(of: find.text('New task'), matching: find.byType(Container))
          .first,
    );
    expect(row.height, greaterThanOrEqualTo(52));
  });
}
