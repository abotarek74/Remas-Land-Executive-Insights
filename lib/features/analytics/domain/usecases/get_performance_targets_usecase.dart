import 'package:remas_land_executive_insights/features/analytics/domain/entities/performance_targets_overview.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/repositories/analytics_repository.dart';

/// Loads the Performance & Targets snapshot.
class GetPerformanceTargetsUseCase {
  const GetPerformanceTargetsUseCase(this._repository);

  final AnalyticsRepository _repository;

  PerformanceTargetsOverview call() {
    return _repository.getPerformanceTargets();
  }
}
