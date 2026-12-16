/// Customer segment progress item.
class CustomerSegmentEntry {
  const CustomerSegmentEntry({
    required this.id,
    required this.metricDisplay,
    required this.fillRatio,
    required this.colorKey,
  });

  final String id;
  final String metricDisplay;
  final double fillRatio;
  final String colorKey;
}

/// Customer acquisition funnel stage.
class CustomerFunnelStage {
  const CustomerFunnelStage({
    required this.id,
    required this.countDisplay,
    required this.widthFactor,
    required this.colorKey,
  });

  final String id;
  final String countDisplay;
  final double widthFactor;
  final String colorKey;
}

/// Complete illustrative Customer Analytics snapshot.
class CustomerAnalyticsOverview {
  const CustomerAnalyticsOverview({
    required this.returningPercent,
    required this.newCustomerPercent,
    required this.segments,
    required this.funnelStages,
    required this.retentionRateDisplay,
    required this.retentionMonths,
    required this.retentionTrendValues,
  });

  final int returningPercent;
  final int newCustomerPercent;
  final List<CustomerSegmentEntry> segments;
  final List<CustomerFunnelStage> funnelStages;
  final String retentionRateDisplay;
  final List<String> retentionMonths;
  final List<double> retentionTrendValues;
}
