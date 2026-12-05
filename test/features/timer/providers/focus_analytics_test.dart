import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/core/analytics/analytics_events.dart';
import 'package:upfler_mobile/features/timer/providers/focus_habits_provider.dart';
import 'package:upfler_mobile/features/timer/providers/focus_stopwatch_provider.dart';
import 'package:upfler_mobile/features/timer/providers/focus_timer_provider.dart';

import '../../../support/fake_analytics.dart';
import '../../../support/settle.dart';
import '../focus_test_support.dart';

const _minute = 60 * 1000;

List<Map<String, Object>> _props(FakeAnalytics analytics, String name) => [
  for (final event in analytics.events)
    if (event.name == name) event.properties,
];

void main() {
  ensureBinding();

  test('a timer tracks started once and an early stop on end', () async {
    final analytics = FakeAnalytics();
    final clock = FakeClock(t0);
    final c = await focusContainer(
      adapter: focusAdapter(),
      clock: clock,
      analytics: analytics,
    );
    final timer = c.read(focusTimerProvider.notifier);

    timer.start();
    clock.now = t0 + 2 * _minute;
    timer.pause();
    timer.start();
    clock.now = t0 + 10 * _minute;
    timer.end();
    await settleAsync();

    expect(_props(analytics, AnalyticsEvents.focusSessionStarted), [
      {'mode': 'timer', 'has_habit': false},
    ]);
    expect(_props(analytics, AnalyticsEvents.focusSessionCompleted), [
      {
        'mode': 'timer',
        'duration_min': 10,
        'early_stop': true,
        'has_habit': false,
      },
    ]);
  });

  test('a timer that runs out is not an early stop', () async {
    final analytics = FakeAnalytics();
    final clock = FakeClock(t0);
    final c = await focusContainer(
      adapter: focusAdapter(),
      clock: clock,
      analytics: analytics,
    );
    final timer = c.read(focusTimerProvider.notifier);

    timer.start();
    clock.now = t0 + 25 * _minute;
    timer.tick();
    await settleAsync();

    expect(_props(analytics, AnalyticsEvents.focusSessionCompleted), [
      {
        'mode': 'timer',
        'duration_min': 25,
        'early_stop': false,
        'has_habit': false,
      },
    ]);
  });

  test('attaching a habit tracks habit_attached and has_habit', () async {
    final analytics = FakeAnalytics();
    final clock = FakeClock(t0);
    final c = await focusContainer(
      adapter: focusAdapter(habits: [habitJson()]),
      clock: clock,
      analytics: analytics,
    );
    await c.read(focusHabitsProvider.future);
    final timer = c.read(focusTimerProvider.notifier);

    timer.selectHabit(habitTemplateId);
    timer.selectHabit(habitTemplateId);
    timer.selectHabit(null);
    timer.selectHabit(habitTemplateId);
    timer.start();
    timer.pause();
    await settleAsync();

    expect(_props(analytics, AnalyticsEvents.habitAttached), [
      {'surface': 'focus', 'template_id': habitTemplateId},
      {'surface': 'focus', 'template_id': habitTemplateId},
    ]);
    expect(_props(analytics, AnalyticsEvents.focusSessionStarted), [
      {'mode': 'timer', 'has_habit': true},
    ]);
  });

  test('a stopwatch tracks started and completed with its habit', () async {
    final analytics = FakeAnalytics();
    final clock = FakeClock(t0);
    final c = await focusContainer(
      adapter: focusAdapter(habits: [habitJson()]),
      clock: clock,
      analytics: analytics,
    );
    await c.read(focusHabitsProvider.future);
    final stopwatch = c.read(focusStopwatchProvider.notifier);

    stopwatch.selectHabit(habitTemplateId);
    stopwatch.start();
    clock.now = t0 + _minute;
    stopwatch.pause();
    stopwatch.start();
    clock.now = t0 + 3 * _minute;
    await stopwatch.logAndReset();
    await settleAsync();

    expect(_props(analytics, AnalyticsEvents.habitAttached), [
      {'surface': 'focus', 'template_id': habitTemplateId},
    ]);
    expect(_props(analytics, AnalyticsEvents.focusSessionStarted), [
      {'mode': 'stopwatch', 'has_habit': true},
    ]);
    expect(_props(analytics, AnalyticsEvents.focusSessionCompleted), [
      {
        'mode': 'stopwatch',
        'duration_min': 3,
        'early_stop': false,
        'has_habit': true,
      },
    ]);
  });
}
