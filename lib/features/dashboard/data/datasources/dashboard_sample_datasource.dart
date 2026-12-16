import 'package:remas_land_executive_insights/features/dashboard/domain/entities/executive_overview.dart';

/// Provides illustrative sample executive data matching the Stitch preview design.
class DashboardSampleDataSource {
  const DashboardSampleDataSource();

  ExecutiveOverview getSampleOverview(DashboardPeriod period) {
    return const ExecutiveOverview(
      totalRevenueDisplay: '4.82M',
      revenueDeltaDisplay: '+14.2%',
      netProfitDisplay: '1.18M',
      netProfitDeltaDisplay: '+9.6%',
      totalOrdersDisplay: '18,420',
      ordersDeltaDisplay: '+6.4%',
      totalBranchesDisplay: '24',
      trendPoints: [
        RevenueTrendPoint(
          monthLabel: 'Jul',
          actualMillions: 2.65,
          targetMillions: 2.85,
        ),
        RevenueTrendPoint(
          monthLabel: 'Aug',
          actualMillions: 3.20,
          targetMillions: 3.10,
        ),
        RevenueTrendPoint(
          monthLabel: 'Sep',
          actualMillions: 3.05,
          targetMillions: 3.35,
        ),
        RevenueTrendPoint(
          monthLabel: 'Oct',
          actualMillions: 3.95,
          targetMillions: 3.60,
        ),
        RevenueTrendPoint(
          monthLabel: 'Nov',
          actualMillions: 4.35,
          targetMillions: 3.90,
        ),
        RevenueTrendPoint(
          monthLabel: 'Dec',
          actualMillions: 4.82,
          targetMillions: 4.20,
        ),
      ],
      latestTrendLabel: '4.82M',
      salesTargetProgress: 0.884,
      salesTargetDisplay: '88.4%',
      avgOrderDisplay: '261.7',
      collectionRateDisplay: '94.2%',
      topBranches: [
        BranchPerformanceItem(
          id: 'riyadh_north',
          revenueDisplay: '1.24M',
          deltaDisplay: '+18.4%',
          progressRatio: 11 / 12,
          tone: BranchPerformanceTone.positive,
        ),
        BranchPerformanceItem(
          id: 'jeddah_corniche',
          revenueDisplay: '980K',
          deltaDisplay: '+12.1%',
          progressRatio: 0.80,
          tone: BranchPerformanceTone.positive,
        ),
      ],
      attentionBranches: [
        BranchPerformanceItem(
          id: 'dammam_waterfront',
          revenueDisplay: '310K',
          deltaDisplay: '-7.8%',
          progressRatio: 0.40,
          tone: BranchPerformanceTone.negative,
        ),
        BranchPerformanceItem(
          id: 'makkah_aziziyah',
          revenueDisplay: '285K',
          deltaDisplay: '-4.2%',
          progressRatio: 1 / 3,
          tone: BranchPerformanceTone.warning,
        ),
      ],
      netProfitMarginDisplay: '24.5%',
      avgBranchRevenueDisplay: '200.8K',
      expenseReturnDisplay: '1.32x',
      annualRunRateDisplay: '57.8M',
    );
  }
}
