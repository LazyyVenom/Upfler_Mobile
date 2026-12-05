import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/analytics/analytics.dart';
import 'package:upfler_mobile/core/analytics/analytics_events.dart';
import 'package:upfler_mobile/core/api/network_status.dart';
import 'package:upfler_mobile/features/pets/widgets/pixel_pet.dart';
import 'package:upfler_mobile/shared/theme/app_theme.dart';
import 'package:upfler_mobile/shared/widgets/ui_widgets.dart';

import '../../support/fake_analytics.dart';

Widget _host(
  Widget child, {
  bool reduceMotion = false,
  FakeAnalytics? analytics,
}) => ProviderScope(
  overrides: [
    networkProbeProvider.overrideWithValue(() async => false),
    if (analytics != null) analyticsProvider.overrideWithValue(analytics),
  ],
  child: MaterialApp(
    theme: buildAppTheme(UiColors.light(), Brightness.light),
    home: MediaQuery(
      data: MediaQueryData(disableAnimations: reduceMotion),
      child: Scaffold(body: child),
    ),
  ),
);

DioException _status(int status) {
  final options = RequestOptions(path: '/x');
  return DioException(
    requestOptions: options,
    type: DioExceptionType.badResponse,
    response: Response(requestOptions: options, statusCode: status),
  );
}

void main() {
  const titles = {
    FailureKind.notFound: 'This page wandered off',
    FailureKind.broken: "Something broke. We've been notified.",
    FailureKind.offline: "You're offline",
    FailureKind.couldNotLoad: "Couldn't load this",
    FailureKind.rateLimited: 'Slow down a little',
    FailureKind.sessionExpired: 'Your session took a nap',
  };

  for (final kind in FailureKind.values) {
    testWidgets('full view renders the ${kind.name} state with a pet', (
      tester,
    ) async {
      var retries = 0;
      await tester.pumpWidget(
        _host(UiFailureView(kind: kind, onRetry: () => retries++)),
      );

      expect(find.byKey(ValueKey('failure-view-${kind.name}')), findsOneWidget);
      expect(find.text(titles[kind]!), findsOneWidget);
      expect(find.text(failureCopyOf(kind).body), findsOneWidget);
      expect(find.byType(PixelPet), findsOneWidget);
      expect(find.text('Go home'), findsOneWidget);
      if (kind == FailureKind.notFound) {
        expect(find.text('Try again'), findsNothing);
      } else {
        await tester.tap(find.text('Try again'));
        expect(retries, 1);
      }
      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('inline renders the ${kind.name} state with retry', (
      tester,
    ) async {
      var retries = 0;
      await tester.pumpWidget(
        _host(UiFailureInline(kind: kind, onRetry: () => retries++)),
      );

      expect(
        find.byKey(ValueKey('failure-inline-${kind.name}')),
        findsOneWidget,
      );
      expect(find.text(titles[kind]!), findsOneWidget);
      await tester.tap(find.text('Retry'));
      expect(retries, 1);
      await tester.pumpWidget(const SizedBox());
    });
  }

  testWidgets('an error is mapped to its kind', (tester) async {
    await tester.pumpWidget(_host(UiFailureInline(error: _status(429))));
    expect(find.text('Slow down a little'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('client errors show the server detail as the body', (
    tester,
  ) async {
    final options = RequestOptions(path: '/x');
    final error = DioException(
      requestOptions: options,
      type: DioExceptionType.badResponse,
      response: Response(
        requestOptions: options,
        statusCode: 422,
        data: {'detail': 'Name is too long'},
      ),
    );
    await tester.pumpWidget(_host(UiFailureInline(error: error)));
    expect(find.text("Couldn't load this"), findsOneWidget);
    expect(find.text('Name is too long'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('the pet animates for a while and then rests', (tester) async {
    await tester.pumpWidget(
      _host(const UiFailurePet(kind: FailureKind.offline)),
    );
    expect(tester.widget<PixelPet>(find.byType(PixelPet)).animate, isTrue);
    expect(tester.hasRunningAnimations, isTrue);

    await tester.pump(failurePetAwakeFor + const Duration(milliseconds: 50));
    expect(tester.widget<PixelPet>(find.byType(PixelPet)).animate, isFalse);
    expect(tester.hasRunningAnimations, isFalse);

    await tester.tap(find.byType(UiFailurePet));
    await tester.pump();
    expect(tester.widget<PixelPet>(find.byType(PixelPet)).animate, isTrue);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('reduced motion keeps the pet still', (tester) async {
    await tester.pumpWidget(
      _host(const UiFailurePet(kind: FailureKind.notFound), reduceMotion: true),
    );
    expect(tester.widget<PixelPet>(find.byType(PixelPet)).animate, isFalse);
    expect(tester.hasRunningAnimations, isFalse);
  });

  testWidgets('offline failures retry by themselves once back online', (
    tester,
  ) async {
    var retries = 0;
    await tester.pumpWidget(
      _host(
        UiFailureInline(kind: FailureKind.offline, onRetry: () => retries++),
      ),
    );
    final container = ProviderScope.containerOf(
      tester.element(find.byType(UiFailureInline)),
    );
    container.read(networkStatusProvider.notifier).reportOffline();
    await tester.pump();
    expect(retries, 0);

    container.read(networkStatusProvider.notifier).reportOnline();
    await tester.pump();
    expect(retries, 1);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('other failures do not retry when the network returns', (
    tester,
  ) async {
    var retries = 0;
    await tester.pumpWidget(
      _host(
        UiFailureInline(
          kind: FailureKind.couldNotLoad,
          onRetry: () => retries++,
        ),
      ),
    );
    final container = ProviderScope.containerOf(
      tester.element(find.byType(UiFailureInline)),
    );
    container.read(networkStatusProvider.notifier).reportOffline();
    container.read(networkStatusProvider.notifier).reportOnline();
    await tester.pump();
    expect(retries, 0);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('the offline banner only shows while offline', (tester) async {
    await tester.pumpWidget(_host(const UiOfflineBanner()));
    expect(find.byKey(const ValueKey('offline-banner')), findsNothing);

    final container = ProviderScope.containerOf(
      tester.element(find.byType(UiOfflineBanner)),
    );
    container.read(networkStatusProvider.notifier).reportOffline();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byKey(const ValueKey('offline-banner')), findsOneWidget);
    expect(find.text("You're offline · showing what we have"), findsOneWidget);

    container.read(networkStatusProvider.notifier).reportOnline();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byKey(const ValueKey('offline-banner')), findsNothing);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('the session notice can be dismissed', (tester) async {
    var dismissed = false;
    await tester.pumpWidget(
      _host(
        UiFailureNotice(
          kind: FailureKind.sessionExpired,
          onDismiss: () => dismissed = true,
        ),
      ),
    );
    expect(find.text('Your session took a nap'), findsOneWidget);
    await tester.tap(find.bySemanticsLabel('Dismiss'));
    expect(dismissed, isTrue);
    await tester.pumpWidget(const SizedBox());
  });

  List<Object> shownKinds(FakeAnalytics analytics) => [
    for (final event in analytics.events)
      if (event.name == AnalyticsEvents.failureShown) event.properties['kind']!,
  ];

  testWidgets('failure_shown fires once per shown kind, not per rebuild', (
    tester,
  ) async {
    final analytics = FakeAnalytics();
    await tester.pumpWidget(
      _host(
        const UiFailureView(kind: FailureKind.couldNotLoad),
        analytics: analytics,
      ),
    );
    await tester.pumpWidget(
      _host(
        const UiFailureView(kind: FailureKind.couldNotLoad),
        analytics: analytics,
      ),
    );
    expect(shownKinds(analytics), ['could_not_load']);

    await tester.pumpWidget(
      _host(
        const UiFailureView(kind: FailureKind.notFound),
        analytics: analytics,
      ),
    );
    expect(shownKinds(analytics), ['could_not_load', 'not_found']);
  });

  testWidgets('inline and notice failures report their kind', (tester) async {
    final analytics = FakeAnalytics();
    await tester.pumpWidget(
      _host(
        const Column(
          children: [
            UiFailureInline(kind: FailureKind.rateLimited),
            UiFailureNotice(kind: FailureKind.sessionExpired),
          ],
        ),
        analytics: analytics,
      ),
    );

    expect(shownKinds(analytics), ['rate_limited', 'session_expired']);
  });

  testWidgets('a build failure reports a crash once', (tester) async {
    final analytics = FakeAnalytics();
    await tester.pumpWidget(
      _host(
        const UiBuildFailure(details: FlutterErrorDetails(exception: 'boom')),
        analytics: analytics,
      ),
    );

    expect(shownKinds(analytics), [crashFailure]);
  });

  test('every failure kind has a snake_case analytics name', () {
    expect(FailureKind.values.map((k) => k.analyticsName), [
      'not_found',
      'broken',
      'offline',
      'could_not_load',
      'rate_limited',
      'session_expired',
    ]);
  });
}
