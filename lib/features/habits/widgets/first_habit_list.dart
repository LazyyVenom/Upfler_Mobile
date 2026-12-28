import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/habits/models/habit_template.dart';
import 'package:upfler_mobile/features/habits/providers/habit_templates_provider.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_take_sheet.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_template_tile.dart';
import 'package:upfler_mobile/features/habits/widgets/start_new_habit_row.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_failure.dart';
import 'package:upfler_mobile/shared/widgets/ui_skeletons.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

const _starters = [
  'Daily Hydration Goal',
  'Read Non-Fiction Books',
  'Morning Run',
  'Deep Code Practice',
];

List<HabitTemplate> starterTemplates(List<HabitTemplate> templates) {
  final preferred = [
    for (final name in _starters)
      ...templates.where((template) => template.name == name).take(1),
  ];
  return [
    ...preferred,
    ...templates.where((template) => !preferred.contains(template)),
  ].take(_starters.length).toList();
}

class FirstHabitList extends ConsumerWidget {
  const FirstHabitList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = context.ui;
    final provider = habitTemplateSearchProvider((
      categoryId: null,
      searchQuery: null,
    ));
    final templates = ref.watch(provider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: UiSpace.s2,
      children: [
        Row(
          children: [
            Expanded(
              child: UiText(
                'Pick your first habit',
                size: UiTextSize.base,
                weight: UiWeight.bold,
                color: ui.textHeading,
              ),
            ),
            UiButton(
              label: 'See all',
              variant: UiButtonVariant.ghost,
              size: UiButtonSize.xs,
              onPressed: () => context.push(habitTemplatesPath),
            ),
          ],
        ),
        if (templates.hasError)
          UiFailureInline(
            error: templates.error,
            onRetry: () => ref.invalidate(provider),
          )
        else if (templates.isLoading && !templates.hasValue)
          const UiSkeletonBlock(rows: 4, rowHeight: 56)
        else
          for (final template in starterTemplates(templates.value ?? const []))
            HabitTemplateTile(
              key: ValueKey(template.id),
              name: template.name,
              category: template.categoryName,
              onTap: () => showHabitTakeSheet(context, template),
              trailing: FaIcon(
                FontAwesomeIcons.plus,
                size: UiIconSize.sm,
                color: ui.textMuted,
              ),
            ),
      ],
    );
  }
}
