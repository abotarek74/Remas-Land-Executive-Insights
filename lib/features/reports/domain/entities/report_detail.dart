/// Weekly actual vs target bar point inside Report Details.
class ReportWeeklyBarPoint {
  const ReportWeeklyBarPoint({
    required this.weekLabel,
    required this.targetScore,
    required this.actualScore,
    this.isExceedingHighlight = false,
  });

  final String weekLabel;
  final double targetScore;
  final double actualScore;
  final bool isExceedingHighlight;
}

/// Regional performance row inside Report Details breakdown table.
class ReportRegionalBreakdownRow {
  const ReportRegionalBreakdownRow({
    required this.regionId,
    required this.revenueDisplay,
    required this.achievementDisplay,
    required this.tone,
  });

  final String regionId;
  final String revenueDisplay;
  final String achievementDisplay;
  final String tone;
}

/// Complete illustrative Report Details preview model.
class ReportDetail {
  const ReportDetail({
    required this.reportId,
    required this.generationDate,
    required this.totalRevenueDisplay,
    required this.revenueDeltaDisplay,
    required this.netProfitDisplay,
    required this.netProfitDeltaDisplay,
    required this.marginDisplay,
    required this.marginDeltaDisplay,
    required this.targetAchDisplay,
    required this.weeklyBars,
    required this.regionalRows,
  });

  final String reportId;
  final String generationDate;
  final String totalRevenueDisplay;
  final String revenueDeltaDisplay;
  final String netProfitDisplay;
  final String netProfitDeltaDisplay;
  final String marginDisplay;
  final String marginDeltaDisplay;
  final String targetAchDisplay;
  final List<ReportWeeklyBarPoint> weeklyBars;
  final List<ReportRegionalBreakdownRow> regionalRows;
}
