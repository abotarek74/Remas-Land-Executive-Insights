import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/customer_analytics_overview.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/usecases/get_customer_analytics_usecase.dart';

/// Manages Customer Analytics overview state.
class CustomerAnalyticsController extends ChangeNotifier {
  CustomerAnalyticsController({required this.getCustomerAnalytics})
      : _overview = getCustomerAnalytics();

  final GetCustomerAnalyticsUseCase getCustomerAnalytics;
  final CustomerAnalyticsOverview _overview;

  CustomerAnalyticsOverview get overview => _overview;
}
