/// Categories for filtering reports in Reports Center.
enum ReportCategory {
  all,
  sales,
  branches,
  financial,
  products,
  customers,
  executive,
}

/// Date range filters for Reports Center.
enum ReportDateFilter { all, month, quarter, year }

/// File format badge for an executive report.
enum ReportFileFormat { pdf, excel }

/// Executive report metadata item.
class ExecutiveReport {
  const ExecutiveReport({
    required this.id,
    required this.category,
    required this.dateFilter,
    required this.format,
    required this.publishedDate,
    required this.searchKeywords,
  });

  final String id;
  final ReportCategory category;
  final ReportDateFilter dateFilter;
  final ReportFileFormat format;
  final String publishedDate;
  final String searchKeywords;
}
