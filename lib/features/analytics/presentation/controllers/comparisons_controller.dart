import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/comparisons_overview.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/usecases/get_comparisons_usecase.dart';

/// Manages Comparisons overview state.
class ComparisonsController extends ChangeNotifier {
  ComparisonsController({required this.getComparisons})
      : _overview = getComparisons();

  final GetComparisonsUseCase getComparisons;
  final ComparisonsOverview _overview;

  ComparisonsOverview get overview => _overview;
}
