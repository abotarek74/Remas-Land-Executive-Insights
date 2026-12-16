/// Target milestone progress entry.
class TargetMilestoneItem {
  const TargetMilestoneItem({
    required this.id,
    required this.percentDisplay,
    required this.progressRatio,
    required this.fractionDisplay,
    required this.tone,
  });

  final String id;
  final String percentDisplay;
  final double progressRatio;
  final String fractionDisplay;
  final String tone;
}

/// Complete illustrative Performance & Targets snapshot.
class PerformanceTargetsOverview {
  const PerformanceTargetsOverview({
    required this.achievementRatio,
    required this.achievementPercentDisplay,
    required this.achievementFractionDisplay,
    required this.milestones,
  });

  final double achievementRatio;
  final String achievementPercentDisplay;
  final String achievementFractionDisplay;
  final List<TargetMilestoneItem> milestones;
}
