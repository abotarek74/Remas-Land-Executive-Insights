/// Sub-navigation tabs shown in the Analytics header strip.
enum AnalyticsSectionTab {
  sales,
  branches,
  products,
  customers,
  financial,
  targets,
  compare,
}

/// Date filter options for Sales Analytics.
enum AnalyticsDateRange { month, week, year }

/// Branch filter options for Sales Analytics.
enum AnalyticsBranchFilter {
  all,
  riyadhNorth,
  jeddahCorniche,
  dammamWaterfront,
  makkahAziziyah,
}

/// Weekly sales trend point for the Line Chart.
class SalesTrendPoint {
  const SalesTrendPoint({
    required this.label,
    required this.valueMillions,
  });

  final String label;
  final double valueMillions;
}

/// Cumulative revenue point for the Area Chart.
class RevenueGrowthPoint {
  const RevenueGrowthPoint({
    required this.label,
    required this.valueMillions,
  });

  final String label;
  final double valueMillions;
}

/// Sales channel comparison bar item.
class ChannelSalesItem {
  const ChannelSalesItem({
    required this.channelLabel,
    required this.valueMillions,
    required this.valueDisplay,
    required this.colorKey,
  });

  final String channelLabel;
  final double valueMillions;
  final String valueDisplay;
  final String colorKey;
}

/// Payment method share item for the Donut Chart.
class PaymentMethodShare {
  const PaymentMethodShare({
    required this.id,
    required this.percentage,
    required this.colorKey,
  });

  final String id;
  final int percentage;
  final String colorKey;
}

/// Complete illustrative Sales Analytics snapshot.
class SalesAnalyticsOverview {
  const SalesAnalyticsOverview({
    required this.revenueDisplay,
    required this.revenueDeltaDisplay,
    required this.ordersDisplay,
    required this.ordersDeltaDisplay,
    required this.avgOrderDisplay,
    required this.avgOrderDeltaDisplay,
    required this.weeklyTrends,
    required this.cumulativeGrowth,
    required this.growthBadgeDisplay,
    required this.channelBars,
    required this.paymentDistribution,
  });

  final String revenueDisplay;
  final String revenueDeltaDisplay;
  final String ordersDisplay;
  final String ordersDeltaDisplay;
  final String avgOrderDisplay;
  final String avgOrderDeltaDisplay;
  final List<SalesTrendPoint> weeklyTrends;
  final List<RevenueGrowthPoint> cumulativeGrowth;
  final String growthBadgeDisplay;
  final List<ChannelSalesItem> channelBars;
  final List<PaymentMethodShare> paymentDistribution;
}
