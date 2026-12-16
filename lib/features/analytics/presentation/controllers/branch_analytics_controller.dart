import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/branch_analytics_overview.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/usecases/get_branch_analytics_usecase.dart';

/// Manages Branch Analytics overview state.
class BranchAnalyticsController extends ChangeNotifier {
  BranchAnalyticsController({required this.getBranchAnalytics})
      : _overview = getBranchAnalytics();

  final GetBranchAnalyticsUseCase getBranchAnalytics;
  final BranchAnalyticsOverview _overview;

  BranchAnalyticsOverview get overview => _overview;
}
