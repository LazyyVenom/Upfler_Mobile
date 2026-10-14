import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/core/api/api_error.dart';
import 'package:upfler_mobile/features/progress/providers/multi_habit_analytics_provider.dart';
import 'package:upfler_mobile/features/progress/widgets/multi_habit_consistency_matrix.dart';
import 'package:upfler_mobile/features/progress/widgets/multi_habit_kpi_bar.dart';
import 'package:upfler_mobile/features/progress/widgets/multi_habit_routine_cards.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_empty_state.dart';
import 'package:upfler_mobile/shared/widgets/ui_skeleton.dart';

class MultiHabitAnalyticsSection extends ConsumerWidget {
  const MultiHabitAnalyticsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final analytics = ref.watch(multiHabitAnalyticsProvider);
    return analytics.when(
      loading: () => const _Loading(),
      error: (error, _) => _Error(
        message: apiErrorMessage(error, 'Failed to load habit analytics'),
        onRetry: () => ref.invalidate(multiHabitAnalyticsProvider),
      ),
      data: (data) {
        if (data.rows.isEmpty) {
          return const UiEmptyState(
            icon: FontAwesomeIcons.leaf,
            message: 'No active habits yet.',
            detail: 'Adopt habits from the tracker tab to view your multi-habit consistency matrix and comparative trends.',
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            MultiHabitKpiBar(data: data),
            const SizedBox(height: UiSpace.s5),
            MultiHabitConsistencyMatrix(data: data),
            const SizedBox(height: UiSpace.s5),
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
        UiSkeleton(height: 64, radius: UiRadius.xl),
        SizedBox(height: UiSpace.s3),
        UiSkeleton(height: 64, radius: UiRadius.xl),
        SizedBox(height: UiSpace.s3),
        UiSkeleton(height: 240, radius: UiRadius.xl2),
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
    return UiEmptyState(
      message: message,
      messageColor: ui.danger,
      actionLabel: 'Retry',
      onAction: onRetry,
    );
  }
}
