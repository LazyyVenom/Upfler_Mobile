import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';
import 'package:upfler_mobile/features/habits/models/habit_log.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/utils/dates.dart';
import 'package:upfler_mobile/shared/utils/number_format.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_list_row.dart';

class HabitLogRow extends StatelessWidget {
  const HabitLogRow({
    super.key,
    required this.log,
    required this.unit,
    required this.deleting,
    required this.disabled,
    required this.onDelete,
  });

  final HabitLogListItem log;
  final String unit;
  final bool deleting;
  final bool disabled;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final date = DateFormat('MMM d').format(parseDateKey(log.date));
    final note = log.logNote;
    return UiListRow(
      leading: SizedBox(
        width: UiSpace.s14,
        child: Text(
          date,
          style: context.text(UiTextSize.xs, color: ui.textMuted),
        ),
      ),
      title: unit.isEmpty
          ? formatAmount(log.value)
          : '${formatAmount(log.value)} $unit',
      subtitle: note == null || note.isEmpty ? null : note,
      trailing: UiButton(
        iconOnly: true,
        variant: UiButtonVariant.ghost,
        size: UiButtonSize.xs,
        loading: deleting,
        leftIcon: const FaIcon(FontAwesomeIcons.trash, size: UiIconSize.xs),
        onPressed: disabled || deleting ? null : onDelete,
        semanticLabel: 'Delete log',
      ),
    );
  }
}
