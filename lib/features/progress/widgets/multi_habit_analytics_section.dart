import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/features/progress/providers/multi_habit_analytics_provider.dart';
import 'package:upfler_mobile/features/progress/widgets/multi_habit_consistency_matrix.dart';
import 'package:upfler_mobile/features/progress/widgets/multi_habit_kpi_bar.dart';
import 'package:upfler_mobile/features/progress/widgets/multi_habit_routine_cards.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_button.dart';
import 'package:upfler_mobile/shared/widgets/ui_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_skeleton.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

class MultiHabitAnalyticsSection extends ConsumerWidget {
  const MultiHabitAnalyticsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = context.ui;
    final analytics = ref.watch(multiHabitAnalyticsProvider);
    return analytics.when(
      loading: () => const _Loading(),
      error: (error, _) => _Error(
        message: apiErrorMessage(error, 'Failed to load habit analytics'),
        onRetry: () => ref.invalidate(multiHabitAnalyticsProvider),
      ),
      data: (data) {
        if (data.rows.isEmpty) {
          return UiCard(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                FaIcon(FontAwesomeIcons.leaf, size: 20, color: ui.accent),
                const SizedBox(height: 12),
                Text(
                  'No active habits yet.',
                  textAlign: TextAlign.center,
                  style: uiTextStyle(
                    context,
                    fontSize: 14,
                    lineHeight: 18,
                    color: ui.text,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Adopt habits from the tracker tab to view your multi-habit consistency matrix and comparative trends.',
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
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            MultiHabitKpiBar(data: data),
            const SizedBox(height: 20),
            MultiHabitConsistencyMatrix(data: data),
            const SizedBox(height: 20),
            MultiHabitRoutineCards(data: data),
          ],
        );
      },
    );
  }
}

class _Loading extends StatelessWidget {
  const _Loading();

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        UiSkeleton(height: 64, radius: 12),
        SizedBox(height: 12),
        UiSkeleton(height: 64, radius: 12),
        SizedBox(height: 12),
        UiSkeleton(height: 240, radius: 16),
      ],
    );
  }
}

class _Error extends StatelessWidget {
  const _Error({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: ui.danger.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: ui.danger.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              message,
              style: uiTextStyle(
                context,
                fontSize: 12,
                lineHeight: 16,
                color: ui.danger,
              ),
            ),
          ),
          UiButton(
            label: 'Retry',
            variant: UiButtonVariant.outline,
            size: UiButtonSize.xs,
            onPressed: onRetry,
          ),
        ],
      ),
    );
  }
}
