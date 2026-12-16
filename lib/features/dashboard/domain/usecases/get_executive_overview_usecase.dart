import 'package:remas_land_executive_insights/features/dashboard/domain/entities/executive_overview.dart';
import 'package:remas_land_executive_insights/features/dashboard/domain/repositories/dashboard_repository.dart';

/// Loads the Executive Overview snapshot for a selected [DashboardPeriod].
class GetExecutiveOverviewUseCase {
  const GetExecutiveOverviewUseCase(this._repository);

  final DashboardRepository _repository;

  ExecutiveOverview call(DashboardPeriod period) {
    return _repository.getExecutiveOverview(period);
  }
}
