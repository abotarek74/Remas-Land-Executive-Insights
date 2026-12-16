import 'package:remas_land_executive_insights/features/reports/domain/entities/executive_report.dart';
import 'package:remas_land_executive_insights/features/reports/domain/repositories/reports_repository.dart';

/// Loads available executive reports.
class GetReportsUseCase {
  const GetReportsUseCase(this._repository);

  final ReportsRepository _repository;

  List<ExecutiveReport> call() {
    return _repository.getReports();
  }
}
