import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:upfler_mobile/features/analytics/utils/heatmap.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/utils/dates.dart';
import 'package:upfler_mobile/shared/utils/number_format.dart';
import 'package:upfler_mobile/shared/widgets/ui_text.dart';

class HeatmapLegend extends StatelessWidget {
  const HeatmapLegend({super.key});

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        UiText('Intensity: Less', size: UiTextSize.s11, color: ui.textMuted),
        const SizedBox(width: UiSpace.s1_5),
        for (var level = 0; level <= 4; level++)
          Padding(
            padding: const EdgeInsets.only(right: UiSpace.s1),
            child: Container(
              width: 13,
              height: 13,
              decoration: BoxDecoration(
                color: heatmapCellColor(ui, DayCell(level: level)),
                borderRadius: UiRadius.brBase,
                border: Border.all(color: ui.border),
              ),
            ),
          ),
        UiText('More', size: UiTextSize.s11, color: ui.textMuted),
      ],
    );
  }
}

class HeatmapSelectionLabel extends StatelessWidget {
  const HeatmapSelectionLabel({
    super.key,
    required this.date,
    required this.value,
    required this.unit,
  });

  final String date;
  final double value;
  final String unit;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final label = DateFormat('EEE, MMM d, y').format(parseDateKey(date));
    return Text.rich(
      TextSpan(
        style: context.text(UiTextSize.s11, color: ui.textMuted),
        children: [
          TextSpan(
            text: '$label  ',
            style: context.text(
              UiTextSize.s11,
              weight: UiWeight.semibold,
              color: ui.text,
            ),
          ),
          if (value > 0)
            TextSpan(text: '${formatAmount(value)} $unit')
          else
            TextSpan(
              text: 'No activity logged',
              style: context.text(UiTextSize.s11, color: ui.textFaded),
            ),
        ],
      ),
    );
  }
}
