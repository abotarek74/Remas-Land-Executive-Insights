import 'package:remas_land_executive_insights/features/reports/domain/entities/executive_report.dart';
import 'package:remas_land_executive_insights/features/reports/domain/entities/report_detail.dart';

/// Domain contract for loading executive reports and report details.
abstract interface class ReportsRepository {
  List<ExecutiveReport> getReports();

  ReportDetail getReportDetail({String? reportId});
}
