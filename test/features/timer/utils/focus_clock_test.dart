import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/timer/utils/focus_clock.dart';

void main() {
  group('remainingSeconds', () {
    test('rounds partial seconds up', () {
      expect(remainingSeconds(targetEndMs: 1000, nowMs: 0), 1);
      expect(remainingSeconds(targetEndMs: 1500, nowMs: 0), 2);
      expect(remainingSeconds(targetEndMs: 1000, nowMs: 1), 1);
    });

    test('clamps to zero once the target has passed', () {
      expect(remainingSeconds(targetEndMs: 1000, nowMs: 1000), 0);
      expect(remainingSeconds(targetEndMs: 1000, nowMs: 5000), 0);
    });

    test('follows the wall clock across a long gap instead of ticks', () {
      const targetEnd = 1500 * 1000;
      expect(remainingSeconds(targetEndMs: targetEnd, nowMs: 0), 1500);
      expect(remainingSeconds(targetEndMs: targetEnd, nowMs: 600 * 1000), 900);
      expect(
        remainingSeconds(targetEndMs: targetEnd, nowMs: 2 * 3600 * 1000),
        0,
      );
    });
  });

  group('stopwatchElapsedMs', () {
    test('uses the stored total when paused', () {
      expect(
        stopwatchElapsedMs(
          isRunning: false,
          startTimeMs: null,
          elapsedMs: 42000,
          nowMs: 999999,
        ),
        42000,
      );
    });

    test('derives elapsed time from the start timestamp when running', () {
      expect(
        stopwatchElapsedMs(
          isRunning: true,
          startTimeMs: 10000,
          elapsedMs: 0,
          nowMs: 70000,
        ),
        60000,
      );
    });

    test('never returns a negative value', () {
      expect(
        stopwatchElapsedMs(
          isRunning: true,
          startTimeMs: 10000,
          elapsedMs: 0,
          nowMs: 5000,
        ),
        0,
      );
    });
  });
}
