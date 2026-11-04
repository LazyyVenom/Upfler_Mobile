import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/features/habits/providers/habit_templates_provider.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_take_sheet.dart';
import 'package:upfler_mobile/features/habits/widgets/habit_template_tile.dart';
import 'package:upfler_mobile/shared/layout/tab_paths.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_empty_state.dart';
import 'package:upfler_mobile/shared/widgets/ui_pressable.dart';
import 'package:upfler_mobile/shared/widgets/ui_skeleton.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

const habitTemplatesPath = '$todayPath/templates';
const _rowLimit = 6;
const _tileWidth = 168.0;
const _rowHeight = 56.0;

class StartNewHabitRow extends ConsumerWidget {
  const StartNewHabitRow({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = context.ui;
    final templates = ref.watch(
      habitTemplateSearchProvider((categoryId: null, searchQuery: null)),
    );
    final items = (templates.value ?? const []).take(_rowLimit).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: UiSpace.s2,
      children: [
        Row(
          children: [
            Expanded(
              child: UiText(
                'Start a new habit',
                size: UiTextSize.sm,
                weight: UiWeight.semibold,
                color: ui.text,
              ),
            ),
            Semantics(
              button: true,
              child: UiPressable(
                onTap: () => context.push(habitTemplatesPath),
                builder: (context, pressed) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: UiSpace.s1),
                  child: UiText(
                    'See all',
                    size: UiTextSize.xs,
                    weight: UiWeight.semibold,
                    color: ui.accent,
                  ),
                ),
              ),
            ),
          ],
        ),
        if (templates.hasError)
          UiEmptyState(
            message: apiErrorMessage(
              templates.error!,
              'Failed to load templates',
            ),
            messageColor: ui.danger,
            variant: UiEmptyStateVariant.compact,
          )
        else if (templates.isLoading && !templates.hasValue)
          SizedBox(
            height: _rowHeight,
            child: Row(
              spacing: UiSpace.s2,
              children: [
                for (var i = 0; i < 2; i++)
                  const Expanded(
                    child: UiSkeleton(height: _rowHeight, radius: UiRadius.lg),
                  ),
              ],
            ),
          )
        else if (items.isNotEmpty)
          SizedBox(
            height: _rowHeight,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: items.length,
              separatorBuilder: (_, _) => const SizedBox(width: UiSpace.s2),
              itemBuilder: (context, index) {
                final template = items[index];
                return SizedBox(
                  width: _tileWidth,
                  child: HabitTemplateTile(
                    name: template.name,
                    category: template.categoryName,
                    iconUrl: template.iconUrl,
                    onTap: () => showHabitTakeSheet(context, template),
                  ),
                );
              },
            ),
          ),
      ],
    );
  }
}
