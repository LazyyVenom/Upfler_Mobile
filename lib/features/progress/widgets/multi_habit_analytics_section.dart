import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:upfler_mobile/features/habits/widgets/start_new_habit_row.dart';
import 'package:upfler_mobile/shared/widgets/ui_failure.dart';
import 'package:upfler_mobile/features/progress/providers/multi_habit_analytics_provider.dart';
import 'package:upfler_mobile/features/progress/widgets/multi_habit_consistency_matrix.dart';
import 'package:upfler_mobile/features/progress/widgets/multi_habit_kpi_bar.dart';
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
      error: (error, _) => UiFailureInline(
        error: error,
        onRetry: () => ref.invalidate(multiHabitAnalyticsProvider),
      ),
      data: (data) {
        if (data.rows.isEmpty) {
          return UiEmptyState(
            icon: FontAwesomeIcons.leaf,
            message: 'No habits yet',
            actionLabel: 'Add a habit',
            actionIcon: FontAwesomeIcons.plus,
            onAction: () => context.push(habitTemplatesPath),
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            MultiHabitKpiBar(data: data),
            const SizedBox(height: UiSpace.s5),
            MultiHabitConsistencyMatrix(data: data),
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
        SizedBox(height: UiSpace.s5),
        UiSkeleton(height: 240, radius: UiRadius.xl2),
      ],
    );
  }
}
