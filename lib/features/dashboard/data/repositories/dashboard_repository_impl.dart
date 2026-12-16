import 'package:remas_land_executive_insights/features/dashboard/data/datasources/dashboard_sample_datasource.dart';
import 'package:remas_land_executive_insights/features/dashboard/domain/entities/executive_overview.dart';
import 'package:remas_land_executive_insights/features/dashboard/domain/repositories/dashboard_repository.dart';

/// Repository implementation backed by illustrative sample data until a live API is connected.
class DashboardRepositoryImpl implements DashboardRepository {
  const DashboardRepositoryImpl(this._sampleDataSource);

  final DashboardSampleDataSource _sampleDataSource;

  @override
  ExecutiveOverview getExecutiveOverview(DashboardPeriod period) {
    return _sampleDataSource.getSampleOverview(period);
  }
}
