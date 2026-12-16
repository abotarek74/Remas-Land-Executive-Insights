import 'package:remas_land_executive_insights/features/analytics/domain/entities/product_analytics_overview.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/repositories/analytics_repository.dart';

/// Loads the Product Analytics snapshot.
class GetProductAnalyticsUseCase {
  const GetProductAnalyticsUseCase(this._repository);

  final AnalyticsRepository _repository;

  ProductAnalyticsOverview call() {
    return _repository.getProductAnalytics();
  }
}
