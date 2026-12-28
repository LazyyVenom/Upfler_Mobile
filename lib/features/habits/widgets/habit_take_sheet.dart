import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/features/habits/models/habit_template.dart';
import 'package:upfler_mobile/features/habits/models/take_habit_request.dart';
import 'package:upfler_mobile/features/habits/providers/my_habits_provider.dart';
import 'package:upfler_mobile/features/habits/utils/habit_format.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_target_form.dart';
import 'package:upfler_mobile/shared/widgets/ui_sheet.dart';

Future<void> showHabitTakeSheet(BuildContext context, HabitTemplate template) {
  return showHabitAddSheet(
    context,
    templateId: template.id,
    name: template.name,
    unitAbbreviation: template.unitAbbreviation,
  );
}

Future<void> showHabitAddSheet(
  BuildContext context, {
  required String templateId,
  required String name,
  String? unitAbbreviation,
  HabitTargetValues? initial,
}) {
  return showUiSheet<void>(
    context,
    title: name,
    builder: (sheetContext) => Consumer(
      builder: (context, ref, _) => HabitTargetForm(
        initial: initial,
        unitSuffix: unitSuffix(unitAbbreviation),
        submitLabel: 'Add',
        onSubmit: (values) async {
          await ref
              .read(myHabitsProvider.notifier)
              .take(
                TakeHabitRequest(
                  templateId: templateId,
                  targetValue: values.targetValue,
                  targetType: values.targetType,
                  publishingType: values.publishingType,
                ),
              );
          if (sheetContext.mounted) {
            Navigator.of(sheetContext).pop();
          }
        },
      ),
    ),
  );
}
