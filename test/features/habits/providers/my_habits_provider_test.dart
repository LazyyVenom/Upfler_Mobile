import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/analytics/analytics.dart';
import 'package:upfler_mobile/core/analytics/analytics_events.dart';
import 'package:upfler_mobile/core/models/publishing_type.dart';
import 'package:upfler_mobile/core/session/session_controller.dart';
import 'package:upfler_mobile/features/habits/models/habit_enums.dart';
import 'package:upfler_mobile/features/habits/models/habit_log.dart';
import 'package:upfler_mobile/features/habits/models/take_habit_request.dart';
import 'package:upfler_mobile/features/habits/providers/my_habits_provider.dart';

import '../../../support/fake_analytics.dart';
import '../../../support/fake_responder_adapter.dart';
import '../../../support/test_app.dart';

const _water = {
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

const _tea = {
  'template_id': 't-tea',
  'name': 'Tea',
  'value': 0,
  'streak': 0,
  'target_value': 1,
  'unit_name': 'Cups',
  'unit_abbreviation': 'cup',
  'min_value': 0,
  'target_type': 'DAILY',
  'publishing_type': 'PUBLIC',
};

const _logResponse = {
  'id': 'log-1',
  'template_id': 't-water',
  'value': 5,
  'date': '2026-10-14',
  'log_note': null,
  'status': 'INCOMPLETE',
  'logged_at': '2026-10-14T08:30:00Z',
  'rewards': null,
};

Future<ProviderContainer> _container(
  FakeResponderAdapter adapter, {
  FakeAnalytics? analytics,
}) async {
  final overrides = await testOverrides(adapter: adapter);
  return ProviderContainer(
    overrides: [
      ...overrides,
      if (analytics != null) analyticsProvider.overrideWithValue(analytics),
      currentUsernameProvider.overrideWithValue('anubhav'),
      profileTimeZoneProvider.overrideWithValue('UTC'),
    ],
  );
}

void main() {
  test('build loads the signed-in user habits', () async {
    final adapter = FakeResponderAdapter((options) => (200, [_water]));
    final container = await _container(adapter);
    addTearDown(container.dispose);

    final habits = await container.read(myHabitsProvider.future);

    expect(habits.single.name, 'Water');
    expect(habits.single.targetType, TargetType.daily);
    expect(adapter.requests.single.method, 'GET');
    expect(adapter.requests.single.path, '/habits/me');
  });

  test('logProgress posts SET for daily habits', () async {
    final adapter = FakeResponderAdapter((options) {
      if (options.method == 'POST') return (200, _logResponse);
      return (200, [_water]);
    });
    final container = await _container(adapter);
    addTearDown(container.dispose);
    await container.read(myHabitsProvider.future);

    final response = await container
        .read(myHabitsProvider.notifier)
        .logProgress(
          const HabitLogCreate(
            templateId: 't-water',
            value: 5,
            date: '2026-10-14',
            mode: LogMode.set,
          ),
        );

    final post = adapter.requests.firstWhere((r) => r.method == 'POST');
    expect(post.path, '/habits/logs');
    expect(post.data, containsPair('mode', 'SET'));
    expect(post.data, containsPair('value', 5));
    expect(post.data, containsPair('template_id', 't-water'));
    expect(post.data, containsPair('date', '2026-10-14'));
    expect(response.id, 'log-1');
  });

  test('logProgress posts INCREMENT for weekly habits', () async {
    final adapter = FakeResponderAdapter((options) {
      if (options.method == 'POST') return (200, _logResponse);
      return (200, const []);
    });
    final container = await _container(adapter);
    addTearDown(container.dispose);
    await container.read(myHabitsProvider.future);

    await container
        .read(myHabitsProvider.notifier)
        .logProgress(
          const HabitLogCreate(
            templateId: 't-water',
            value: 1,
            date: '2026-10-14',
            mode: LogMode.increment,
          ),
        );

    final post = adapter.requests.firstWhere((r) => r.method == 'POST');
    expect(post.data, containsPair('mode', 'INCREMENT'));
  });

  test('removeLog deletes the log and refreshes habits', () async {
    final adapter = FakeResponderAdapter((options) {
      if (options.method == 'DELETE') return (204, null);
      return (200, [_water]);
    });
    final container = await _container(adapter);
    addTearDown(container.dispose);
    await container.read(myHabitsProvider.future);

    await container
        .read(myHabitsProvider.notifier)
        .removeLog('log-1', templateId: 't-water');

    final methods = adapter.requests.map((r) => '${r.method} ${r.path}');
    expect(methods, contains('DELETE /habits/logs/log-1'));
    expect(
      adapter.requests.where((r) => r.path == '/habits/me').length,
      greaterThanOrEqualTo(2),
    );
  });

  test('take posts the target and refreshes', () async {
    final adapter = FakeResponderAdapter((options) {
      if (options.method == 'POST') return (200, null);
      return (200, [_water]);
    });
    final container = await _container(adapter);
    addTearDown(container.dispose);
    await container.read(myHabitsProvider.future);

    await container
        .read(myHabitsProvider.notifier)
        .take(
          const TakeHabitRequest(
            templateId: 't-water',
            targetValue: 10,
            targetType: TargetType.weekly,
            publishingType: PublishingType.friends,
          ),
        );

    final post = adapter.requests.firstWhere((r) => r.method == 'POST');
    expect(post.path, '/habits');
    expect(post.data, {
      'template_id': 't-water',
      'target_value': 10.0,
      'target_type': 'WEEKLY',
      'publishing_type': 'FRIENDS',
    });
  });

  test('remove deletes the habit and drops it from state', () async {
    final adapter = FakeResponderAdapter((options) {
      if (options.method == 'DELETE') return (204, null);
      return (200, [_water]);
    });
    final container = await _container(adapter);
    addTearDown(container.dispose);
    await container.read(myHabitsProvider.future);

    await container.read(myHabitsProvider.notifier).remove('t-water');

    expect(adapter.requests.last.path, '/habits/t-water');
    expect(container.read(myHabitsProvider).value, isEmpty);
  });

  test('a failed refresh keeps the error for the screen', () async {
    var fail = false;
    final adapter = FakeResponderAdapter((options) {
      if (fail) return (500, {'detail': 'Server down'});
      return (200, [_water]);
    });
    final container = await _container(adapter);
    addTearDown(container.dispose);
    await container.read(myHabitsProvider.future);

    fail = true;
    await container.read(myHabitsProvider.notifier).refresh();

    final state = container.read(myHabitsProvider);
    expect(state.hasError, isTrue);
    expect(state.error, isA<DioException>());
  });

  test('a refresh that lands after the user changed is ignored', () async {
    var user = 'anubhav';
    final gate = Completer<void>();
    var holdNextFetch = false;
    final adapter = FakeResponderAdapter((options) async {
      if (holdNextFetch) {
        holdNextFetch = false;
        await gate.future;
        return (200, [_water]);
      }
      return (200, [_tea]);
    });
    final overrides = await testOverrides(adapter: adapter);
    final container = ProviderContainer(
      overrides: [
        ...overrides,
        currentUsernameProvider.overrideWith((ref) => user),
        profileTimeZoneProvider.overrideWithValue('UTC'),
      ],
    );
    addTearDown(container.dispose);
    await container.read(myHabitsProvider.future);

    holdNextFetch = true;
    final stale = container.read(myHabitsProvider.notifier).refresh();
    user = 'someone-else';
    container.invalidate(currentUsernameProvider);
    await container.read(myHabitsProvider.future);
    gate.complete();
    await stale;

    expect(container.read(myHabitsProvider).value?.map((h) => h.name), ['Tea']);
  });

  test('logProgress tracks habit_logged after the API succeeds', () async {
    final analytics = FakeAnalytics();
    final adapter = FakeResponderAdapter((options) {
      if (options.method == 'POST') return (200, _logResponse);
      return (200, [_water]);
    });
    final container = await _container(adapter, analytics: analytics);
    addTearDown(container.dispose);
    await container.read(myHabitsProvider.future);

    await container
        .read(myHabitsProvider.notifier)
        .logProgress(
          const HabitLogCreate(
            templateId: 't-water',
            value: 5,
            date: '2026-10-14',
            mode: LogMode.set,
          ),
          source: HabitLogSource.ring,
        );

    expect(analytics.events.single.name, 'habit_logged');
    expect(analytics.events.single.properties, {
      'template_id': 't-water',
      'source': 'ring',
    });
  });

  test('logProgress tracks nothing when the API fails', () async {
    final analytics = FakeAnalytics();
    final adapter = FakeResponderAdapter((options) {
      if (options.method == 'POST') return (500, {'detail': 'boom'});
      return (200, [_water]);
    });
    final container = await _container(adapter, analytics: analytics);
    addTearDown(container.dispose);
    await container.read(myHabitsProvider.future);

    await expectLater(
      container
          .read(myHabitsProvider.notifier)
          .logProgress(
            const HabitLogCreate(
              templateId: 't-water',
              value: 5,
              date: '2026-10-14',
              mode: LogMode.set,
            ),
          ),
      throwsA(anything),
    );

    expect(analytics.events, isEmpty);
  });

  test('take tracks habit_adopted only for a new habit', () async {
    final analytics = FakeAnalytics();
    final adapter = FakeResponderAdapter((options) {
      if (options.method == 'POST') return (200, null);
      return (200, [_water]);
    });
    final container = await _container(adapter, analytics: analytics);
    addTearDown(container.dispose);
    await container.read(myHabitsProvider.future);
    final notifier = container.read(myHabitsProvider.notifier);

    await notifier.take(
      const TakeHabitRequest(templateId: 't-water', targetValue: 10),
    );
    expect(analytics.events, isEmpty);

    await notifier.take(
      const TakeHabitRequest(templateId: 't-tea', targetValue: 1),
    );
    expect(analytics.events.single.name, AnalyticsEvents.habitAdopted);
    expect(analytics.events.single.properties, {'template_id': 't-tea'});
  });

  test('removeLog tracks habit_log_undone after the API succeeds', () async {
    final analytics = FakeAnalytics();
    final adapter = FakeResponderAdapter((options) {
      if (options.method == 'DELETE') return (204, null);
      return (200, [_water]);
    });
    final container = await _container(adapter, analytics: analytics);
    addTearDown(container.dispose);
    await container.read(myHabitsProvider.future);

    await container
        .read(myHabitsProvider.notifier)
        .removeLog('log-1', templateId: 't-water');

    expect(analytics.events.single.name, AnalyticsEvents.habitLogUndone);
    expect(analytics.events.single.properties, {'template_id': 't-water'});
  });

  test('a failed removeLog tracks nothing', () async {
    final analytics = FakeAnalytics();
    final adapter = FakeResponderAdapter((options) {
      if (options.method == 'DELETE') return (500, {'detail': 'boom'});
      return (200, [_water]);
    });
    final container = await _container(adapter, analytics: analytics);
    addTearDown(container.dispose);
    await container.read(myHabitsProvider.future);

    await expectLater(
      container
          .read(myHabitsProvider.notifier)
          .removeLog('log-1', templateId: 't-water'),
      throwsA(anything),
    );

    expect(analytics.events, isEmpty);
  });
}
