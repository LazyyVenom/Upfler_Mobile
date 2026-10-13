import 'package:flutter_test/flutter_test.dart';
import 'package:upfler_mobile/features/habits/models/habit_enums.dart';
import 'package:upfler_mobile/features/habits/utils/habit_validation.dart';

void main() {
  group('validateHabitTemplate', () {
    test('accepts a complete template', () {
      expect(
        validateHabitTemplate(
          name: 'Read',
          categoryId: 'cat',
          habitType: HabitType.positive,
          unitId: 'unit',
        ),
        isNull,
      );
    });

    test('requires a non-blank name', () {
      expect(
        validateHabitTemplate(
          name: '   ',
          categoryId: 'cat',
          habitType: HabitType.positive,
          unitId: 'unit',
        ),
        'Name is required',
      );
    });

    test('rejects names longer than 60 characters after trimming', () {
      expect(
        validateHabitTemplate(
          name: ' ${'a' * 61} ',
          categoryId: 'cat',
          habitType: HabitType.positive,
          unitId: 'unit',
        ),
        'Name must be 60 characters or fewer',
      );
      expect(
        validateHabitTemplate(
          name: 'a' * 60,
          categoryId: 'cat',
          habitType: HabitType.positive,
          unitId: 'unit',
        ),
        isNull,
      );
    });

    test('reports missing category, habit type and unit in order', () {
      expect(
        validateHabitTemplate(
          name: 'Read',
          categoryId: null,
          habitType: HabitType.positive,
          unitId: 'unit',
        ),
        'Category is required',
      );
      expect(
        validateHabitTemplate(
          name: 'Read',
          categoryId: 'cat',
          habitType: null,
          unitId: 'unit',
        ),
        'Habit type is required',
      );
      expect(
        validateHabitTemplate(
          name: 'Read',
          categoryId: 'cat',
          habitType: HabitType.positive,
          unitId: '',
        ),
        'Unit is required',
      );
    });
  });
}
