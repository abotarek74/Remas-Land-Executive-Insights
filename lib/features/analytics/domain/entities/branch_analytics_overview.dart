/// Tone used for branch ranking bars and heatmap cells.
enum BranchHeatmapTone { success, primary, warning, danger }

/// Ranked branch entry in Branch Performance Ranking.
class RankedBranchEntry {
  const RankedBranchEntry({
    required this.id,
    required this.revenueDisplay,
    required this.fillRatio,
    required this.colorKey,
  });

  final String id;
  final String revenueDisplay;
  final double fillRatio;
  final String colorKey;
}

/// Actual vs Target comparison entry for grouped bar chart.
class BranchTargetComparison {
  const BranchTargetComparison({
    required this.code,
    required this.actualScore,
    required this.targetScore,
    required this.isUnderTarget,
  });

  final String code;
  final double actualScore;
  final double targetScore;
  final bool isUnderTarget;
}

/// Regional contribution slice for the Donut chart.
class RegionalContributionSlice {
  const RegionalContributionSlice({
    required this.id,
    required this.percentage,
    required this.colorKey,
  });

  final String id;
  final int percentage;
  final String colorKey;
}

/// Single metric cell in the Branch Performance Heatmap.
class HeatmapCellValue {
  const HeatmapCellValue({
    required this.valueDisplay,
    required this.tone,
  });

  final String valueDisplay;
  final BranchHeatmapTone tone;
}

/// One row in the Branch Performance Heatmap.
class BranchHeatmapRow {
  const BranchHeatmapRow({
    required this.cityId,
    required this.cells,
  });

  final String cityId;
  final List<HeatmapCellValue> cells;
}

/// Complete illustrative Branch Analytics snapshot.
class BranchAnalyticsOverview {
  const BranchAnalyticsOverview({
    required this.rankedBranches,
    required this.actualVsTarget,
    required this.totalContributionDisplay,
    required this.regionalContributions,
    required this.heatmapRows,
  });

  final List<RankedBranchEntry> rankedBranches;
  final List<BranchTargetComparison> actualVsTarget;
  final String totalContributionDisplay;
  final List<RegionalContributionSlice> regionalContributions;
  final List<BranchHeatmapRow> heatmapRows;
}
