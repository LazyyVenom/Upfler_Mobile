import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/features/habits/providers/habit_templates_provider.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_take_sheet.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_template_tile.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

class YourHabitTemplatesSection extends ConsumerWidget {
  const YourHabitTemplatesSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = context.ui;
    final mine = ref.watch(myHabitTemplatesProvider);
    final items = mine.value ?? const [];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 10,
      children: [
        UiButton(
          label: 'Create New Template',
          variant: UiButtonVariant.secondary,
          size: UiButtonSize.sm,
          fullWidth: true,
          leftIcon: FaIcon(FontAwesomeIcons.plus, size: 10, color: ui.accent),
          onPressed: () => context.push('/habits/create'),
        ),
        if (mine.hasError)
          Text(
            apiErrorMessage(mine.error!, 'Failed to load your templates'),
            style: uiTextStyle(
              context,
              fontSize: 12,
              lineHeight: 16,
              color: ui.danger,
            ),
          )
        else if (items.isEmpty && mine.isLoading)
          Text(
            'Loading...',
            style: uiTextStyle(
              context,
              fontSize: 12,
              lineHeight: 16,
              color: ui.textMuted,
            ),
          )
        else if (items.isEmpty)
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              border: Border.all(color: ui.border),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              spacing: 6,
              children: [
                FaIcon(FontAwesomeIcons.leaf, size: 12, color: ui.textMuted),
                Text(
                  'No custom templates created yet.',
                  textAlign: TextAlign.center,
                  style: uiTextStyle(
                    context,
                    fontSize: 12,
                    lineHeight: 16,
                    color: ui.textMuted,
                  ),
                ),
              ],
            ),
          )
        else
          Column(
            spacing: 6,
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
