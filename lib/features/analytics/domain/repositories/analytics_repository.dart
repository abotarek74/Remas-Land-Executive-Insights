import 'package:remas_land_executive_insights/features/analytics/domain/entities/branch_analytics_overview.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/comparisons_overview.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/customer_analytics_overview.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/financial_analytics_overview.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/performance_targets_overview.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/product_analytics_overview.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/sales_analytics_overview.dart';

/// Domain contract for loading Analytics screen snapshots.
abstract interface class AnalyticsRepository {
  SalesAnalyticsOverview getSalesAnalytics({
    required AnalyticsDateRange dateRange,
    required AnalyticsBranchFilter branchFilter,
  });

  BranchAnalyticsOverview getBranchAnalytics();

  ProductAnalyticsOverview getProductAnalytics();

  CustomerAnalyticsOverview getCustomerAnalytics();

  FinancialAnalyticsOverview getFinancialAnalytics();

  PerformanceTargetsOverview getPerformanceTargets();

  ComparisonsOverview getComparisons();
}
