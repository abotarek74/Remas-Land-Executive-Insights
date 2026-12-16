import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/sales_analytics_overview.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/usecases/get_sales_analytics_usecase.dart';

/// Manages Sales Analytics filters and overview data state.
class SalesAnalyticsController extends ChangeNotifier {
  SalesAnalyticsController({required this.getSalesAnalytics}) {
    _overview = getSalesAnalytics(
      dateRange: _dateRange,
      branchFilter: _branchFilter,
    );
  }

  final GetSalesAnalyticsUseCase getSalesAnalytics;

  AnalyticsDateRange _dateRange = AnalyticsDateRange.month;
  AnalyticsBranchFilter _branchFilter = AnalyticsBranchFilter.all;
  late SalesAnalyticsOverview _overview;

  AnalyticsDateRange get dateRange => _dateRange;
  AnalyticsBranchFilter get branchFilter => _branchFilter;
  SalesAnalyticsOverview get overview => _overview;

  void setDateRange(AnalyticsDateRange range) {
    if (_dateRange == range) {
      return;
    }
    _dateRange = range;
    _reload();
  }

  void setBranchFilter(AnalyticsBranchFilter branch) {
    if (_branchFilter == branch) {
      return;
    }
    _branchFilter = branch;
    _reload();
  }

  void _reload() {
    _overview = getSalesAnalytics(
      dateRange: _dateRange,
      branchFilter: _branchFilter,
    );
    notifyListeners();
  }
}
