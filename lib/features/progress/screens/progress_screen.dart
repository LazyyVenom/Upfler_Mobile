import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upfler_mobile/features/gamification/providers/xp_providers.dart';
import 'package:upfler_mobile/features/gamification/widgets/recent_rewards_widget.dart';
import 'package:upfler_mobile/features/progress/providers/custom_progress_provider.dart';
import 'package:upfler_mobile/features/progress/providers/multi_habit_analytics_provider.dart';
import 'package:upfler_mobile/features/progress/widgets/multi_habit_analytics_section.dart';
import 'package:upfler_mobile/features/progress/widgets/progress_bars_widget.dart';
import 'package:upfler_mobile/features/progress/widgets/xp_summary_widget.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/widgets/ui_page_header.dart';

class ProgressScreen extends ConsumerWidget {
  const ProgressScreen({super.key});

  Future<void> _refresh(WidgetRef ref) async {
    ref.invalidate(multiHabitAnalyticsProvider);
    ref.invalidate(xpStatusProvider);
    ref.invalidate(xpHistoryProvider);
    ref.invalidate(rewardHistoryProvider);
    await ref.read(customProgressProvider.notifier).fetchItems();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = context.ui;
    return Scaffold(
      backgroundColor: ui.base,
      body: SafeArea(
        child: RefreshIndicator(
          color: ui.accent,
          onRefresh: () => _refresh(ref),
          child: const SingleChildScrollView(
            physics: AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.fromLTRB(16, 16, 16, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                UiPageHeader(title: 'Progress'),
                SizedBox(height: 16),
                MultiHabitAnalyticsSection(),
                SizedBox(height: 20),
                ProgressBarsWidget(),
                SizedBox(height: 16),
                XpSummaryWidget(),
                SizedBox(height: 16),
                RecentRewardsWidget(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
