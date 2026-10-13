import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:upfler_mobile/shared/theme/ui_colors.dart';

class XpTrendChart extends StatelessWidget {
  const XpTrendChart({super.key, required this.values});

  final List<int> values;

  @override
  Widget build(BuildContext context) {
    final ui = context.ui;
    final maxValue = values.fold<int>(0, (max, v) => v > max ? v : max);
    return SizedBox(
      height: 128,
      child: BarChart(
        BarChartData(
          alignment: BarChartAlignment.spaceBetween,
          maxY: maxValue == 0 ? 1 : maxValue * 1.15,
          gridData: const FlGridData(show: false),
          borderData: FlBorderData(show: false),
          titlesData: const FlTitlesData(show: false),
          barTouchData: const BarTouchData(enabled: false),
          barGroups: [
            for (var i = 0; i < values.length; i++)
              BarChartGroupData(
                x: i,
                barRods: [
                  BarChartRodData(
                    toY: values[i].toDouble(),
                    width: 4,
                    color: values[i] > 0 ? ui.accent : ui.surfaceOverlay,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
