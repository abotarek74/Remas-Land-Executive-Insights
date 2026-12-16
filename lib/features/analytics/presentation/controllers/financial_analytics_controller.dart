import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/financial_analytics_overview.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/usecases/get_financial_analytics_usecase.dart';

/// Manages Financial Analytics overview state.
class FinancialAnalyticsController extends ChangeNotifier {
  FinancialAnalyticsController({required this.getFinancialAnalytics})
      : _overview = getFinancialAnalytics();

  final GetFinancialAnalyticsUseCase getFinancialAnalytics;
  final FinancialAnalyticsOverview _overview;

  FinancialAnalyticsOverview get overview => _overview;
}
