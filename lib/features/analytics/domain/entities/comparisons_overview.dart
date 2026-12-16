/// Quarterly YoY comparison point.
class QuarterlyYoyPoint {
  const QuarterlyYoyPoint({
    required this.quarterLabel,
    required this.currentYearScore,
    required this.previousYearScore,
  });

  final String quarterLabel;
  final double currentYearScore;
  final double previousYearScore;
}

/// Side-by-side benchmark row.
class BenchmarkComparisonRow {
  const BenchmarkComparisonRow({
    required this.id,
    required this.valuePairDisplay,
  });

  final String id;
  final String valuePairDisplay;
}

/// Complete illustrative Comparisons snapshot.
class ComparisonsOverview {
  const ComparisonsOverview({
    required this.momDeltaDisplay,
    required this.momValuesDisplay,
    required this.yoyDeltaDisplay,
    required this.yoyValuesDisplay,
    required this.currentYearLabel,
    required this.previousYearLabel,
    required this.quarterlyYoy,
    required this.benchmarks,
  });

  final String momDeltaDisplay;
  final String momValuesDisplay;
  final String yoyDeltaDisplay;
  final String yoyValuesDisplay;
  final String currentYearLabel;
  final String previousYearLabel;
  final List<QuarterlyYoyPoint> quarterlyYoy;
  final List<BenchmarkComparisonRow> benchmarks;
}
