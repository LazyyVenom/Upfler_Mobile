import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/goals/widgets/goal_sheet.dart';
import 'package:upfler_mobile/features/learnings/widgets/learning_form_sheet.dart';
import 'package:upfler_mobile/features/social/widgets/create_post_sheet.dart';
import 'package:upfler_mobile/features/tasks/widgets/task_sheet.dart';
import 'package:upfler_mobile/shared/layout/tab_paths.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_divider.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';
import 'package:upfler_mobile/shared/widgets/ui_sheet.dart';

const double _tile = 36;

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
    padding: const EdgeInsets.fromLTRB(UiSpace.s4, 0, UiSpace.s4, UiSpace.s4),
    builder: (sheetContext) => _CreateGroup(
      onPick: (option) => Navigator.of(sheetContext).pop(option),
    ),
  );
  if (picked == null || !context.mounted) {
    return;
  }
  picked.run(context);
}

class _CreateGroup extends StatelessWidget {
  const _CreateGroup({required this.onPick});

  final ValueChanged<_CreateOption> onPick;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: ui.surface,
        borderRadius: UiRadius.brXl2,
        border: Border.all(color: ui.border, width: UiBorder.width),
      ),
      child: ClipRRect(
        borderRadius: UiRadius.brXl2,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 0; i < _options.length; i++) ...[
              if (i > 0)
                const Padding(
                  padding: EdgeInsets.only(
                    left: UiSpace.s4 + _tile + UiSpace.s3,
                  ),
                  child: UiDivider(),
                ),
              _CreateRow(option: _options[i], onTap: () => onPick(_options[i])),
            ],
          ],
        ),
      ),
    );
  }
}

class _CreateRow extends StatelessWidget {
  const _CreateRow({required this.option, required this.onTap});

  final _CreateOption option;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return UiPressable(
      onTap: onTap,
      builder: (context, pressed) => Container(
        color: pressed ? ui.hover : null,
        height: UiSpace.s14,
        padding: const EdgeInsets.symmetric(horizontal: UiSpace.s4),
        child: Row(
          spacing: UiSpace.s3,
          children: [
            Container(
              width: _tile,
              height: _tile,
              decoration: BoxDecoration(
                color: ui.accentMuted,
                borderRadius: UiRadius.brLg,
              ),
              alignment: Alignment.center,
              child: FaIcon(option.icon, size: 16, color: ui.accent),
            ),
            Expanded(
              child: UiText(
                option.title,
                size: UiTextSize.base,
                weight: UiWeight.medium,
                color: ui.text,
                maxLines: 1,
              ),
            ),
            FaIcon(
              FontAwesomeIcons.chevronRight,
              size: 12,
              color: ui.textMuted,
            ),
          ],
        ),
      ),
    );
  }
}
