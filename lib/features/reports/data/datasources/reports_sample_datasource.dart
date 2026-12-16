import 'package:remas_land_executive_insights/features/reports/domain/entities/executive_report.dart';
import 'package:remas_land_executive_insights/features/reports/domain/entities/report_detail.dart';

/// Provides illustrative executive report metadata & preview details matching Stitch.
class ReportsSampleDataSource {
  const ReportsSampleDataSource();

  ReportDetail getSampleReportDetail({String? reportId}) {
    return ReportDetail(
      reportId: reportId ?? 'rep_1',
      generationDate: '2026-12-01',
      totalRevenueDisplay: '4.82M',
      revenueDeltaDisplay: '+14.2% MoM',
      netProfitDisplay: '1.18M',
      netProfitDeltaDisplay: '+9.6% MoM',
      marginDisplay: '24.5%',
      marginDeltaDisplay: '+1.1 pts',
      targetAchDisplay: '108.4%',
      weeklyBars: const [
        ReportWeeklyBarPoint(
          weekLabel: 'W1',
          targetScore: 70,
          actualScore: 80,
        ),
        ReportWeeklyBarPoint(
          weekLabel: 'W2',
          targetScore: 74,
          actualScore: 88,
        ),
        ReportWeeklyBarPoint(
          weekLabel: 'W3',
          targetScore: 80,
          actualScore: 94,
        ),
        ReportWeeklyBarPoint(
          weekLabel: 'W4',
          targetScore: 86,
          actualScore: 104,
          isExceedingHighlight: true,
        ),
      ],
      regionalRows: const [
        ReportRegionalBreakdownRow(
          regionId: 'riyadh',
          revenueDisplay: '1.94M',
          achievementDisplay: '112%',
          tone: 'success',
        ),
        ReportRegionalBreakdownRow(
          regionId: 'jeddah',
          revenueDisplay: '1.42M',
          achievementDisplay: '105%',
          tone: 'success',
        ),
        ReportRegionalBreakdownRow(
          regionId: 'dammam',
          revenueDisplay: '0.88M',
          achievementDisplay: '78%',
          tone: 'danger',
        ),
        ReportRegionalBreakdownRow(
          regionId: 'makkah',
          revenueDisplay: '0.58M',
          achievementDisplay: '101%',
          tone: 'primary',
        ),
      ],
    );
  }

  List<ExecutiveReport> getSampleReports() {
    return const [
      ExecutiveReport(
        id: 'rep_1',
        category: ReportCategory.executive,
        dateFilter: ReportDateFilter.month,
        format: ReportFileFormat.pdf,
        publishedDate: '2026-12-01',
        searchKeywords:
            'الملخص التنفيذي الشهري للأداء العام التقارير التنفيذية الملخصة Monthly Executive Performance Summary Executive Summary Reports',
      ),
      ExecutiveReport(
        id: 'rep_2',
        category: ReportCategory.financial,
        dateFilter: ReportDateFilter.month,
        format: ReportFileFormat.excel,
        publishedDate: '2026-11-30',
        searchKeywords:
            'التقرير المالي الشهري والأرباح والخسائر التقارير المالية Monthly Financial P&L Statement Financial Reports',
      ),
      ExecutiveReport(
        id: 'rep_3',
        category: ReportCategory.branches,
        dateFilter: ReportDateFilter.quarter,
        format: ReportFileFormat.pdf,
        publishedDate: '2026-11-28',
        searchKeywords:
            'مقارنة أداء الفروع والمستهدفات تقارير أداء الفروع Branch Performance vs Targets Comparison Branch Performance Reports',
      ),
      ExecutiveReport(
        id: 'rep_4',
        category: ReportCategory.sales,
        dateFilter: ReportDateFilter.month,
        format: ReportFileFormat.excel,
        publishedDate: '2026-11-25',
        searchKeywords:
            'تقرير المبيعات وطرق الدفع تقارير المبيعات Sales Payment Channels Breakdown Sales Reports',
      ),
      ExecutiveReport(
        id: 'rep_5',
        category: ReportCategory.products,
        dateFilter: ReportDateFilter.quarter,
        format: ReportFileFormat.pdf,
        publishedDate: '2026-11-20',
        searchKeywords:
            'أعلى الفئات والمنتجات مبيعاً تقارير المنتجات Top Selling Categories Products Report Product Reports',
      ),
      ExecutiveReport(
        id: 'rep_6',
        category: ReportCategory.customers,
        dateFilter: ReportDateFilter.year,
        format: ReportFileFormat.pdf,
        publishedDate: '2026-11-15',
        searchKeywords:
            'تقرير نمو العملاء ومعدل الاحتفاظ تقارير العملاء Customer Growth Retention Report Customer Reports',
      ),
    ];
  }
}
