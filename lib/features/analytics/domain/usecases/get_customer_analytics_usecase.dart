import 'package:remas_land_executive_insights/features/analytics/domain/entities/customer_analytics_overview.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/repositories/analytics_repository.dart';

/// Loads the Customer Analytics snapshot.
class GetCustomerAnalyticsUseCase {
  const GetCustomerAnalyticsUseCase(this._repository);

  final AnalyticsRepository _repository;

  CustomerAnalyticsOverview call() {
    return _repository.getCustomerAnalytics();
  }
}
