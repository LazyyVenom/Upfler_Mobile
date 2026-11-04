import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:upfler_mobile/features/analytics/models/analytics_period.dart';
import 'package:upfler_mobile/shared/theme/ui.dart';
import 'package:upfler_mobile/shared/widgets/ui_dropdown.dart';
import 'package:upfler_mobile/shared/widgets/ui_tabs.dart';

const _monthNames = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'May',
  'Jun',
  'Jul',
  'Aug',
  'Sep',
  'Oct',
  'Nov',
  'Dec',
];

class PeriodSelector extends StatelessWidget {
  const PeriodSelector({
    super.key,
    required this.period,
    required this.todayYear,
    required this.todayMonth,
    required this.onChanged,
  });

  final AnalyticsPeriod period;
  final int todayYear;
  final int todayMonth;
  final ValueChanged<AnalyticsPeriod> onChanged;

  @override
  Widget build(BuildContext context) {
    final years = [for (var i = 0; i < 5; i++) todayYear - i];
    final months = [
      for (var m = 1; m <= 12; m++)
        if (period.year != todayYear || m <= todayMonth) m,
    ];
    final month = period.month;
    return Wrap(
      spacing: UiSpace.s2,
      runSpacing: UiSpace.s2,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        UiTabs(
          tabs: const [
            UiTab(label: 'Year'),
            UiTab(label: 'Month'),
          ],
          selectedIndex: period.isYearView ? 0 : 1,
          onChanged: (index) => onChanged(
            index == 0
                ? AnalyticsPeriod(year: period.year)
                : AnalyticsPeriod(year: period.year, month: todayMonth),
          ),
          compact: true,
          expand: false,
        ),
        SizedBox(
          width: UiSpace.s28,
          child: UiDropdown<int>(
            options: [
              for (final year in years)
                UiDropdownOption(value: year, label: '$year'),
            ],
            value: period.year,
            onChanged: (year) => onChanged(
              AnalyticsPeriod(
                year: year,
                month: month == null
                    ? null
                    : year == todayYear
                    ? math.min(month, todayMonth)
                    : month,
              ),
            ),
            compact: true,
          ),
        ),
        if (month != null)
          SizedBox(
            width: UiSpace.s28,
            child: UiDropdown<int>(
              options: [
                for (final m in months)
                  UiDropdownOption(value: m, label: _monthNames[m - 1]),
              ],
              value: month,
              onChanged: (m) =>
                  onChanged(AnalyticsPeriod(year: period.year, month: m)),
              compact: true,
            ),
          ),
      ],
    );
  }
}
