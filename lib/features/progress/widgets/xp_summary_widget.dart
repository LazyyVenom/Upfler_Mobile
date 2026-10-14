import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:upfler_mobile/features/gamification/providers/xp_providers.dart';
import 'package:upfler_mobile/features/gamification/widgets/xp_bar.dart';
import 'package:upfler_mobile/features/progress/widgets/progress_section.dart';
import 'package:upfler_mobile/features/progress/widgets/xp_trend_chart.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/utils/number_format.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

class XpSummaryWidget extends ConsumerWidget {
  const XpSummaryWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ui = context.ui;
    final xp = ref.watch(xpStatusProvider);
    final history = ref.watch(xpHistoryProvider);
    final level = xp.value?.level;
    return ProgressSection(
      heading: 'Your Level',
      count: level == null || level == 0 ? null : 'Lvl $level',
      child: xp.when(
        loading: () => _Text(text: 'Loading XP...', color: ui.textMuted),
        error: (_, _) =>
            _Text(text: 'Failed to load XP data', color: ui.textMuted),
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
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: ui.accent.withValues(alpha: 0.2),
                      ),
                    ),
                    child: FaIcon(
                      FontAwesomeIcons.star,
                      size: 14,
                      color: ui.accent,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          status.levelName.isEmpty
                              ? status.tier
                              : status.levelName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: uiTextStyle(
                            context,
                            fontSize: 12,
                            lineHeight: 16,
                            color: ui.text,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          'Level ${status.level} · ${status.tier}',
                          style: uiTextStyle(
                            context,
                            fontSize: 11,
                            lineHeight: 14,
                            color: ui.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              XpBar(
                level: status.level,
                tier: status.tier,
                levelName: status.levelName,
                xpIntoLevel: status.xpIntoLevel,
                xpForNextLevel: status.xpForNextLevel,
                isMaxLevel: status.isMaxLevel,
                compact: true,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Text(
                    'Total XP earned',
                    style: uiTextStyle(
                      context,
                      fontSize: 12,
                      lineHeight: 16,
                      color: ui.textMuted,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '${formatAmount(status.xp, maxFractionDigits: 0)} XP',
                    style: uiTextStyle(
                      context,
                      fontSize: 12,
                      lineHeight: 16,
                      color: ui.text,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              if (history.value != null) ...[
                const SizedBox(height: 12),
                XpTrendChart(values: history.value!.values.toList()),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _Text extends StatelessWidget {
  const _Text({required this.text, required this.color});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: uiTextStyle(context, fontSize: 12, lineHeight: 16, color: color),
    );
  }
}
