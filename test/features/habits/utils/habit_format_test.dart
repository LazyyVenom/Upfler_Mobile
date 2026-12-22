import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/habits/models/habit_enums.dart';
import 'package:upfler_mobile/features/habits/utils/habit_format.dart';
import 'package:upfler_mobile/shared/widgets/ui_streak_badge.dart';

void main() {
  group('streakPeriodFor', () {
    test('maps each target type to its streak period', () {
      expect(streakPeriodFor(TargetType.daily), UiStreakPeriod.daily);
      expect(streakPeriodFor(TargetType.weekly), UiStreakPeriod.weekly);
      expect(streakPeriodFor(TargetType.monthly), UiStreakPeriod.monthly);
    });
  });

  test('unitDisplay adds the abbreviation only when it says more', () {
    expect(unitDisplay('Kilometers', 'km'), 'Kilometers (km)');
    expect(unitDisplay('Sessions', 'sessions'), 'Sessions');
    expect(unitDisplay('Times', null), 'Times');
  });

  test('unitFor uses the singular for one', () {
    expect(unitFor(1, 'sessions'), 'session');
    expect(unitFor(1, 'glasses'), 'glass');
    expect(unitFor(2, 'sessions'), 'sessions');
    expect(unitFor(1, 'km'), 'km');
    expect(unitFor(1, null), '');
  });
}
