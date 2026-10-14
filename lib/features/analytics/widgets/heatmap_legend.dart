import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:upfler_mobile/features/analytics/utils/heatmap.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/utils/dates.dart';
import 'package:upfler_mobile/shared/utils/number_format.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

class HeatmapLegend extends StatelessWidget {
  const HeatmapLegend({super.key});

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final labelStyle = uiTextStyle(
      context,
      fontSize: 11,
      lineHeight: 14,
      color: ui.textMuted,
    );
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('Intensity: Less', style: labelStyle),
        const SizedBox(width: 6),
        for (var level = 0; level <= 4; level++)
          Padding(
            padding: const EdgeInsets.only(right: 3),
            child: Container(
              width: 13,
              height: 13,
              decoration: BoxDecoration(
                color: heatmapCellColor(ui, DayCell(level: level)),
                borderRadius: BorderRadius.circular(3),
                border: Border.all(color: ui.border),
              ),
            ),
          ),
        Text('More', style: labelStyle),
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
        style: uiTextStyle(
          context,
          fontSize: 11,
          lineHeight: 14,
          color: ui.textMuted,
        ),
        children: [
          TextSpan(
            text: '$label  ',
            style: TextStyle(color: ui.text, fontWeight: FontWeight.w600),
          ),
          if (value > 0)
            TextSpan(text: '${formatAmount(value)} $unit')
          else
            TextSpan(
              text: 'No activity logged',
              style: TextStyle(color: ui.textFaded),
            ),
        ],
      ),
    );
  }
}
