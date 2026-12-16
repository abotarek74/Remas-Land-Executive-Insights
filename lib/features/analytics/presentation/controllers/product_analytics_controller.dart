import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/product_analytics_overview.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/usecases/get_product_analytics_usecase.dart';

/// Manages Product Analytics overview state.
class ProductAnalyticsController extends ChangeNotifier {
  ProductAnalyticsController({required this.getProductAnalytics})
      : _overview = getProductAnalytics();

  final GetProductAnalyticsUseCase getProductAnalytics;
  final ProductAnalyticsOverview _overview;

  ProductAnalyticsOverview get overview => _overview;
}
