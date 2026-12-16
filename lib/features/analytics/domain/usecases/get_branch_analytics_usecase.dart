import 'package:remas_land_executive_insights/features/analytics/domain/entities/branch_analytics_overview.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/repositories/analytics_repository.dart';

/// Loads the Branch Analytics snapshot.
class GetBranchAnalyticsUseCase {
  const GetBranchAnalyticsUseCase(this._repository);

  final AnalyticsRepository _repository;

  BranchAnalyticsOverview call() {
    return _repository.getBranchAnalytics();
  }
}
