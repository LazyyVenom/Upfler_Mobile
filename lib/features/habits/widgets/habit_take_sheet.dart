import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/habits/models/habit_template.dart';
import 'package:upfler_mobile/features/habits/models/take_habit_request.dart';
import 'package:upfler_mobile/features/habits/providers/my_habits_provider.dart';
import 'package:upfler_mobile/features/habits/utils/habit_format.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_target_form.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_sheet.dart';

Future<void> showHabitTakeSheet(BuildContext context, HabitTemplate template) {
  return showUiSheet<void>(
    context,
    title: template.name,
    builder: (sheetContext) => Consumer(
      builder: (context, ref, _) => HabitTargetForm(
        unitSuffix: unitSuffix(template.unitAbbreviation),
        submitLabel: 'Add to My Habits',
        submitIcon: const FaIcon(
          FontAwesomeIcons.arrowRight,
          size: UiIconSize.sm,
        ),
        onCancel: () => Navigator.of(sheetContext).pop(),
        onSubmit: (values) async {
          await ref
              .read(myHabitsProvider.notifier)
              .take(
                TakeHabitRequest(
                  templateId: template.id,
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
