import 'package:remas_land_executive_insights/features/analytics/data/datasources/analytics_sample_datasource.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/branch_analytics_overview.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/comparisons_overview.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/customer_analytics_overview.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/financial_analytics_overview.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/performance_targets_overview.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/product_analytics_overview.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/sales_analytics_overview.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/repositories/analytics_repository.dart';

/// Repository implementation backed by illustrative sample data until a live API is connected.
class AnalyticsRepositoryImpl implements AnalyticsRepository {
  const AnalyticsRepositoryImpl(this._sampleDataSource);

  final AnalyticsSampleDataSource _sampleDataSource;

  @override
  SalesAnalyticsOverview getSalesAnalytics({
    required AnalyticsDateRange dateRange,
    required AnalyticsBranchFilter branchFilter,
  }) {
    return _sampleDataSource.getSampleSalesAnalytics(
      dateRange: dateRange,
      branchFilter: branchFilter,
    );
  }

  @override
  BranchAnalyticsOverview getBranchAnalytics() {
    return _sampleDataSource.getSampleBranchAnalytics();
  }

  @override
  ProductAnalyticsOverview getProductAnalytics() {
    return _sampleDataSource.getSampleProductAnalytics();
  }

  @override
  CustomerAnalyticsOverview getCustomerAnalytics() {
    return _sampleDataSource.getSampleCustomerAnalytics();
  }

  @override
  FinancialAnalyticsOverview getFinancialAnalytics() {
    return _sampleDataSource.getSampleFinancialAnalytics();
  }

  @override
  PerformanceTargetsOverview getPerformanceTargets() {
    return _sampleDataSource.getSamplePerformanceTargets();
  }

  @override
  ComparisonsOverview getComparisons() {
    return _sampleDataSource.getSampleComparisons();
  }
}
