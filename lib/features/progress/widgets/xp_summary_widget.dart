import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/gamification/providers/xp_providers.dart';
import 'package:upfler_mobile/features/gamification/widgets/xp_bar.dart';
import 'package:upfler_mobile/features/progress/widgets/xp_trend_chart.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/utils/number_format.dart';
import 'package:upfler_mobile/shared/widgets/ui_empty_state.dart';
import 'package:upfler_mobile/shared/widgets/ui_section_card.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class XpSummaryWidget extends ConsumerWidget {
  const XpSummaryWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = context.ui;
    final xp = ref.watch(xpStatusProvider);
    final history = ref.watch(xpHistoryProvider);
    final level = xp.value?.level;
    return UiSectionCard(
      heading: 'Your Level',
      count: level == null || level == 0 ? null : 'Lvl $level',
      child: xp.when(
        loading: () => const UiEmptyState(
          message: 'Loading XP...',
          variant: UiEmptyStateVariant.compact,
        ),
        error: (_, _) => const UiEmptyState(
          message: 'Failed to load XP data',
          variant: UiEmptyStateVariant.compact,
        ),
        data: (status) {
          if (status == null) return const SizedBox.shrink();
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: ui.accentMuted,
                      borderRadius: UiRadius.brLg,
                      border: Border.all(
                        color: ui.accent.withValues(alpha: 0.2),
                      ),
                    ),
                    child: FaIcon(
                      FontAwesomeIcons.star,
                      size: UiIconSize.md,
                      color: ui.accent,
                    ),
                  ),
                  const SizedBox(width: UiSpace.s2_5),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        UiText(
                          status.levelName.isEmpty
                              ? status.tier
                              : status.levelName,
                          size: UiTextSize.xs,
                          weight: UiWeight.bold,
                          color: ui.text,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        UiText(
                          'Level ${status.level} · ${status.tier}',
                          size: UiTextSize.s11,
                          color: ui.textMuted,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: UiSpace.s3),
              XpBar(
                level: status.level,
                tier: status.tier,
                levelName: status.levelName,
                xpIntoLevel: status.xpIntoLevel,
                xpForNextLevel: status.xpForNextLevel,
                isMaxLevel: status.isMaxLevel,
                compact: true,
              ),
              const SizedBox(height: UiSpace.s3),
              Row(
                children: [
                  UiText(
                    'Total XP earned',
                    size: UiTextSize.xs,
                    color: ui.textMuted,
                  ),
                  const Spacer(),
                  UiText(
                    '${formatAmount(status.xp, maxFractionDigits: 0)} XP',
                    size: UiTextSize.xs,
                    weight: UiWeight.bold,
                    color: ui.text,
                  ),
                ],
              ),
              if (history.value != null) ...[
                const SizedBox(height: UiSpace.s3),
                XpTrendChart(values: history.value!.values.toList()),
              ],
            ],
          );
        },
      ),
    );
  }
}
