import 'package:remas_land_executive_insights/features/analytics/domain/entities/comparisons_overview.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/repositories/analytics_repository.dart';

/// Loads the Comparisons snapshot.
class GetComparisonsUseCase {
  const GetComparisonsUseCase(this._repository);

  final AnalyticsRepository _repository;

  ComparisonsOverview call() {
    return _repository.getComparisons();
  }
}
