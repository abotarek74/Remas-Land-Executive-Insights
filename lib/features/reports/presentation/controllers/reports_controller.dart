import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/features/reports/domain/entities/executive_report.dart';
import 'package:remas_land_executive_insights/features/reports/domain/usecases/get_reports_usecase.dart';

/// Manages Reports Center search, category, and date range filtering state.
class ReportsController extends ChangeNotifier {
  ReportsController({required this.getReports}) : _allReports = getReports();

  final GetReportsUseCase getReports;
  final List<ExecutiveReport> _allReports;

  String _searchQuery = '';
  ReportCategory _selectedCategory = ReportCategory.all;
  ReportDateFilter _selectedDate = ReportDateFilter.all;

  String get searchQuery => _searchQuery;
  ReportCategory get selectedCategory => _selectedCategory;
  ReportDateFilter get selectedDate => _selectedDate;

  List<ExecutiveReport> get filteredReports {
    final q = _searchQuery.trim().toLowerCase();
    return _allReports.where((report) {
      final catMatch = _selectedCategory == ReportCategory.all ||
          report.category == _selectedCategory;
      final dateMatch = _selectedDate == ReportDateFilter.all ||
          report.dateFilter == _selectedDate;
      final queryMatch =
          q.isEmpty || report.searchKeywords.toLowerCase().contains(q);
      return catMatch && dateMatch && queryMatch;
    }).toList(growable: false);
  }

  void setSearchQuery(String query) {
    if (_searchQuery == query) {
      return;
    }
    _searchQuery = query;
    notifyListeners();
  }

  void setCategory(ReportCategory category) {
    if (_selectedCategory == category) {
      return;
    }
    _selectedCategory = category;
    notifyListeners();
  }

  void setDateFilter(ReportDateFilter date) {
    if (_selectedDate == date) {
      return;
    }
    _selectedDate = date;
    notifyListeners();
  }

  void resetFilters() {
    _searchQuery = '';
    _selectedCategory = ReportCategory.all;
    _selectedDate = ReportDateFilter.all;
    notifyListeners();
  }
}
