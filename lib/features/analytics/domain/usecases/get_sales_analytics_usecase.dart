import 'package:remas_land_executive_insights/features/analytics/domain/entities/sales_analytics_overview.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/repositories/analytics_repository.dart';

/// Loads the Sales Analytics snapshot for the chosen date range and branch filter.
class GetSalesAnalyticsUseCase {
  const GetSalesAnalyticsUseCase(this._repository);

  final AnalyticsRepository _repository;

  SalesAnalyticsOverview call({
    required AnalyticsDateRange dateRange,
    required AnalyticsBranchFilter branchFilter,
  }) {
    return _repository.getSalesAnalytics(
      dateRange: dateRange,
      branchFilter: branchFilter,
    );
  }
}
