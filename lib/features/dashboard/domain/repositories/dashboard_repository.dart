import 'package:remas_land_executive_insights/features/dashboard/domain/entities/executive_overview.dart';

/// Domain contract for loading the Executive Overview snapshot.
abstract interface class DashboardRepository {
  ExecutiveOverview getExecutiveOverview(DashboardPeriod period);
}
