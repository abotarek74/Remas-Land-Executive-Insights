import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/features/reports/domain/entities/report_detail.dart';
import 'package:remas_land_executive_insights/features/reports/domain/usecases/get_report_detail_usecase.dart';

/// Manages Report Details preview state.
class ReportDetailController extends ChangeNotifier {
  ReportDetailController({
    required this.getReportDetail,
    String? reportId,
  }) : _detail = getReportDetail(reportId: reportId);

  final GetReportDetailUseCase getReportDetail;
  final ReportDetail _detail;

  ReportDetail get detail => _detail;
}
