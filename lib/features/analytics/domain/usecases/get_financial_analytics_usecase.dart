import 'package:remas_land_executive_insights/features/analytics/domain/entities/financial_analytics_overview.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/repositories/analytics_repository.dart';

/// Loads the Financial Analytics snapshot.
class GetFinancialAnalyticsUseCase {
  const GetFinancialAnalyticsUseCase(this._repository);

  final AnalyticsRepository _repository;

  FinancialAnalyticsOverview call() {
    return _repository.getFinancialAnalytics();
  }
}
