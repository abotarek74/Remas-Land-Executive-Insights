/// Monthly Revenue vs Expenses bar comparison point.
class FinancialRevExpPoint {
  const FinancialRevExpPoint({
    required this.monthLabel,
    required this.revenueScore,
    required this.expenseScore,
  });

  final String monthLabel;
  final double revenueScore;
  final double expenseScore;
}

/// Waterfall breakdown step (`startRatio`..`endRatio` in `0.0..1.0` of total revenue).
class FinancialWaterfallStep {
  const FinancialWaterfallStep({
    required this.label,
    required this.valueDisplay,
    required this.startRatio,
    required this.endRatio,
    required this.colorKey,
    this.isHighlightedLabel = false,
  });

  final String label;
  final String valueDisplay;
  final double startRatio;
  final double endRatio;
  final String colorKey;
  final bool isHighlightedLabel;
}

/// Complete illustrative Financial Analytics snapshot.
class FinancialAnalyticsOverview {
  const FinancialAnalyticsOverview({
    required this.grossProfitDisplay,
    required this.grossMarginDisplay,
    required this.netProfitDisplay,
    required this.netMarginDisplay,
    required this.opMarginDisplay,
    required this.opMarginDeltaDisplay,
    required this.revVsExpPoints,
    required this.waterfallSteps,
    required this.cashFlowNetDisplay,
    required this.cashFlowMonths,
    required this.cashFlowValues,
  });

  final String grossProfitDisplay;
  final String grossMarginDisplay;
  final String netProfitDisplay;
  final String netMarginDisplay;
  final String opMarginDisplay;
  final String opMarginDeltaDisplay;
  final List<FinancialRevExpPoint> revVsExpPoints;
  final List<FinancialWaterfallStep> waterfallSteps;
  final String cashFlowNetDisplay;
  final List<String> cashFlowMonths;
  final List<double> cashFlowValues;
}
