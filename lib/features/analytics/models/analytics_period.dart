class AnalyticsPeriod {
  const AnalyticsPeriod({required this.year, this.month});

  final int year;
  final int? month;

  bool get isYearView => month == null;

  @override
  bool operator ==(Object other) =>
      other is AnalyticsPeriod && other.year == year && other.month == month;

  @override
  int get hashCode => Object.hash(year, month);
}
