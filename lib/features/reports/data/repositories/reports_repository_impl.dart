import 'package:remas_land_executive_insights/features/reports/data/datasources/reports_sample_datasource.dart';
import 'package:remas_land_executive_insights/features/reports/domain/entities/executive_report.dart';
import 'package:remas_land_executive_insights/features/reports/domain/entities/report_detail.dart';
import 'package:remas_land_executive_insights/features/reports/domain/repositories/reports_repository.dart';

/// Repository implementation backed by illustrative sample data until a live API is connected.
class ReportsRepositoryImpl implements ReportsRepository {
  const ReportsRepositoryImpl(this._sampleDataSource);

  final ReportsSampleDataSource _sampleDataSource;

  @override
  List<ExecutiveReport> getReports() {
    return _sampleDataSource.getSampleReports();
  }

  @override
  ReportDetail getReportDetail({String? reportId}) {
    return _sampleDataSource.getSampleReportDetail(reportId: reportId);
  }
}
