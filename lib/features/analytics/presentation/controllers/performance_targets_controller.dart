import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/performance_targets_overview.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/usecases/get_performance_targets_usecase.dart';

/// Manages Performance & Targets overview state.
class PerformanceTargetsController extends ChangeNotifier {
  PerformanceTargetsController({required this.getPerformanceTargets})
      : _overview = getPerformanceTargets();

  final GetPerformanceTargetsUseCase getPerformanceTargets;
  final PerformanceTargetsOverview _overview;

  PerformanceTargetsOverview get overview => _overview;
}
