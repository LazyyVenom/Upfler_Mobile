import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/goals/widgets/goal_sheet.dart';
import 'package:upfler_mobile/features/learnings/widgets/learning_form_sheet.dart';
import 'package:upfler_mobile/features/social/widgets/create_post_sheet.dart';
import 'package:upfler_mobile/features/tasks/widgets/task_sheet.dart';
import 'package:upfler_mobile/shared/layout/tab_paths.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_list_row.dart';
import 'package:upfler_mobile/shared/widgets/ui_sheet.dart';

class _CreateOption {
  const _CreateOption(this.icon, this.title, this.run);

  final FaIconData icon;
  final String title;
  final void Function(BuildContext context) run;
}

void _openTemplates(BuildContext context) =>
    context.push('$todayPath/templates');

void _goFocus(BuildContext context) => context.go(focusPath);

const _options = <_CreateOption>[
  _CreateOption(FontAwesomeIcons.listCheck, 'New task', showTaskSheet),
  _CreateOption(FontAwesomeIcons.seedling, 'New habit', _openTemplates),
  _CreateOption(FontAwesomeIcons.bullseye, 'New goal', showGoalSheet),
  _CreateOption(FontAwesomeIcons.penToSquare, 'New post', showCreatePostSheet),
  _CreateOption(
    FontAwesomeIcons.lightbulb,
    'New learning',
    showLearningFormSheet,
  ),
  _CreateOption(FontAwesomeIcons.clock, 'Start focus', _goFocus),
];

Future<void> showCreateSheet(BuildContext context) async {
  final picked = await showUiSheet<_CreateOption>(
    context,
    title: 'Create',
    builder: (sheetContext) => Padding(
      padding: const EdgeInsets.fromLTRB(UiSpace.s4, 0, UiSpace.s4, UiSpace.s4),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final option in _options)
            Padding(
              padding: const EdgeInsets.only(bottom: UiSpace.s2),
              child: UiListRow(
                title: option.title,
                leading: FaIcon(
                  option.icon,
                  size: 16,
                  color: sheetContext.ui.textMuted,
                ),
                onTap: () => Navigator.of(sheetContext).pop(option),
              ),
            ),
        ],
      ),
    ),
  );
  if (picked == null || !context.mounted) {
    return;
  }
  picked.run(context);
}
