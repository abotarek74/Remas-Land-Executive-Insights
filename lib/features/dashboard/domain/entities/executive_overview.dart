/// Time filter options on the Executive Overview dashboard.
enum DashboardPeriod { today, week, month, year, custom }

/// Interactive calculation tool modes in the Executive Tools section.
enum ExecutiveCalculatorMode { margin, vat, breakeven, growth }

/// Semantic status tone for branch performance and badges.
enum BranchPerformanceTone { positive, negative, warning }

/// A single data point for the Revenue Trend chart.
class RevenueTrendPoint {
  const RevenueTrendPoint({
    required this.monthLabel,
    required this.actualMillions,
    required this.targetMillions,
  });

  final String monthLabel;
  final double actualMillions;
  final double targetMillions;
}

/// Branch comparison item for top-performing and attention-needed groups.
class BranchPerformanceItem {
  const BranchPerformanceItem({
    required this.id,
    required this.revenueDisplay,
    required this.deltaDisplay,
    required this.progressRatio,
    required this.tone,
  });

  final String id;
  final String revenueDisplay;
  final String deltaDisplay;
  final double progressRatio;
  final BranchPerformanceTone tone;
}

/// Complete illustrative executive overview snapshot for the Dashboard screen.
class ExecutiveOverview {
  const ExecutiveOverview({
    required this.totalRevenueDisplay,
    required this.revenueDeltaDisplay,
    required this.netProfitDisplay,
    required this.netProfitDeltaDisplay,
    required this.totalOrdersDisplay,
    required this.ordersDeltaDisplay,
    required this.totalBranchesDisplay,
    required this.trendPoints,
    required this.latestTrendLabel,
    required this.salesTargetProgress,
    required this.salesTargetDisplay,
    required this.avgOrderDisplay,
    required this.collectionRateDisplay,
    required this.topBranches,
    required this.attentionBranches,
    required this.netProfitMarginDisplay,
    required this.avgBranchRevenueDisplay,
    required this.expenseReturnDisplay,
    required this.annualRunRateDisplay,
  });

  final String totalRevenueDisplay;
  final String revenueDeltaDisplay;
  final String netProfitDisplay;
  final String netProfitDeltaDisplay;
  final String totalOrdersDisplay;
  final String ordersDeltaDisplay;
  final String totalBranchesDisplay;
  final List<RevenueTrendPoint> trendPoints;
  final String latestTrendLabel;
  final double salesTargetProgress;
  final String salesTargetDisplay;
  final String avgOrderDisplay;
  final String collectionRateDisplay;
  final List<BranchPerformanceItem> topBranches;
  final List<BranchPerformanceItem> attentionBranches;
  final String netProfitMarginDisplay;
  final String avgBranchRevenueDisplay;
  final String expenseReturnDisplay;
  final String annualRunRateDisplay;
}
