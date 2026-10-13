import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:upfler_mobile/features/analytics/utils/heatmap.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';
import 'package:upfler_mobile/shared/utils/number_format.dart';
import 'package:upfler_mobile/shared/widgets/ui_text_style.dart';

const _chartHeight = 208.0;

class HabitTrendChart extends StatelessWidget {
  const HabitTrendChart({super.key, required this.data, this.unitAbbreviation});

  final Map<String, double> data;
  final String? unitAbbreviation;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final unit = unitAbbreviation ?? '';
    final labelStyle = uiTextStyle(
      context,
      fontSize: 10,
      lineHeight: 12,
      color: ui.textMuted,
    );
    if (data.isEmpty) {
      return SizedBox(
        height: 192,
        child: Center(
          child: Text(
            'No logged data for this period.',
            style: labelStyle.copyWith(fontSize: 12),
          ),
        ),
      );
    }

    final keys = data.keys.toList()..sort();
    final origin = parseDateKey(keys.first);
    final spots = [
      for (final key in keys)
        FlSpot(
          parseDateKey(key).difference(origin).inDays.toDouble(),
          data[key]!,
        ),
    ];
    final maxX = math.max(spots.last.x, 1.0);
    final xInterval = math.max(1.0, (maxX / 4).ceilToDouble());
    final dateFormat = DateFormat('MMM d');

    return SizedBox(
      height: _chartHeight,
      child: LineChart(
        LineChartData(
          minX: 0,
          maxX: maxX,
          minY: 0,
          gridData: FlGridData(
            drawVerticalLine: false,
            getDrawingHorizontalLine: (_) => FlLine(
              color: ui.border,
              strokeWidth: 1,
              dashArray: const [3, 3],
            ),
          ),
          borderData: FlBorderData(show: false),
          titlesData: FlTitlesData(
            topTitles: const AxisTitles(),
            rightTitles: const AxisTitles(),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 40,
                getTitlesWidget: (value, meta) => SideTitleWidget(
                  meta: meta,
                  child: Text(formatAmount(value), style: labelStyle),
                ),
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: xInterval,
                getTitlesWidget: (value, meta) => SideTitleWidget(
                  meta: meta,
                  child: Text(
                    dateFormat.format(
                      origin.add(Duration(days: value.round())),
                    ),
                    style: labelStyle,
                  ),
                ),
              ),
            ),
          ),
          lineTouchData: LineTouchData(
            touchTooltipData: LineTouchTooltipData(
              getTooltipItems: (touched) => [
                for (final spot in touched)
                  LineTooltipItem(
                    '${dateFormat.format(origin.add(Duration(days: spot.x.round())))}\n'
                    '${formatAmount(spot.y)}${unit.isEmpty ? '' : ' $unit'}',
                    uiTextStyle(
                      context,
                      fontSize: 11,
                      lineHeight: 14,
                      color: ui.text,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
              ],
            ),
          ),
          lineBarsData: [
            LineChartBarData(
              spots: spots,
              isCurved: true,
              preventCurveOverShooting: true,
              color: ui.seriesIndigo,
              barWidth: 2,
              dotData: const FlDotData(show: false),
              belowBarData: BarAreaData(
                show: true,
                color: ui.seriesIndigo.withValues(alpha: 0.12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
