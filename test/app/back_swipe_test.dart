import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/shared/layout/app_shell.dart';
import 'package:upfler_mobile/shared/layout/native_route.dart';
import 'package:upfler_mobile/shared/theme/accents.dart';
import 'package:upfler_mobile/shared/theme/theme_controller.dart';
import 'package:upfler_mobile/shared/widgets/ui_toast.dart';

GoRouter _router() => GoRouter(
  initialLocation: '/today',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, shell) => UiTabShell(navigationShell: shell),
      branches: [
        for (final tab in ['feed', 'today', 'focus', 'you'])
          StatefulShellBranch(
            routes: [
              nativeRoute(
                path: '/$tab',
                builder: (context, state) => Scaffold(body: Text('root $tab')),
                routes: [
                  nativeRoute(
                    path: 'detail',
                    builder: (context, state) =>
                        Scaffold(body: Text('detail $tab')),
                  ),
                ],
              ),
            ],
          ),
      ],
    ),
  ],
);

void main() {
  for (final tab in ['feed', 'today', 'focus', 'you']) {
    testWidgets('iOS edge swipe pops a pushed page in $tab', (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      final router = _router();
      await tester.pumpWidget(
        MaterialApp.router(
          theme: themeFor(Brightness.dark, AccentId.indigo),
          routerConfig: router,
          builder: (context, child) => UiToastHost(child: child!),
        ),
      );
      router.go('/$tab');
      await tester.pumpAndSettle();
      unawaited(router.push('/$tab/detail'));
      await tester.pumpAndSettle();
      expect(find.text('detail $tab'), findsOneWidget);
      final gesture = await tester.startGesture(const Offset(5, 300));
      for (var i = 0; i < 10; i++) {
        await gesture.moveBy(const Offset(60, 0));
        await tester.pump(const Duration(milliseconds: 16));
      }
      await gesture.up();
      await tester.pumpAndSettle();
      expect(find.text('detail $tab'), findsNothing);
      expect(find.text('root $tab'), findsOneWidget);
      debugDefaultTargetPlatformOverride = null;
    });
  }
}
