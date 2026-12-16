import 'package:remas_land_executive_insights/features/reports/domain/entities/report_detail.dart';
import 'package:remas_land_executive_insights/features/reports/domain/repositories/reports_repository.dart';

/// Loads detailed preview data for an executive report.
class GetReportDetailUseCase {
  const GetReportDetailUseCase(this._repository);

  final ReportsRepository _repository;

  ReportDetail call({String? reportId}) {
    return _repository.getReportDetail(reportId: reportId);
  }
}
