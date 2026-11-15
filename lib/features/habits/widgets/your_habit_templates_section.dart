import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/features/habits/providers/habit_templates_provider.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_take_sheet.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_template_create_sheet.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_template_tile.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_empty_state.dart';
import 'package:upfler_mobile/shared/widgets/ui_skeletons.dart';

class YourHabitTemplatesSection extends ConsumerWidget {
  const YourHabitTemplatesSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = context.ui;
    final mine = ref.watch(myHabitTemplatesProvider);
    final items = mine.value ?? const [];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: UiSpace.s2_5,
      children: [
        UiButton(
          label: 'Create New Template',
          variant: UiButtonVariant.secondary,
          size: UiButtonSize.sm,
          fullWidth: true,
          leftIcon: FaIcon(
            FontAwesomeIcons.plus,
            size: UiIconSize.xs,
            color: ui.accent,
          ),
          onPressed: () => showHabitTemplateCreateSheet(context),
        ),
        if (mine.hasError)
          UiEmptyState(
            message: apiErrorMessage(
              mine.error!,
              'Failed to load your templates',
            ),
            messageColor: ui.danger,
            variant: UiEmptyStateVariant.compact,
          )
        else if (items.isEmpty && mine.isLoading)
          const UiSkeletonBlock(rows: 2, rowHeight: 64)
        else if (items.isEmpty)
          const UiEmptyState(
            icon: FontAwesomeIcons.leaf,
            message: 'No custom templates yet',
            description: 'Create a template to reuse your own routine.',
          )
        else
          Column(
            spacing: UiSpace.s1_5,
            children: [
              for (final template in items)
                HabitTemplateTile(
                  name: template.name,
                  category: template.categoryName,
                  iconUrl: template.iconUrl,
                  onTap: () => showHabitTakeSheet(context, template),
                ),
            ],
          ),
      ],
    );
  }
}
