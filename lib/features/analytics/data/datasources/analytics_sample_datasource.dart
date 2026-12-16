import 'package:remas_land_executive_insights/features/analytics/domain/entities/branch_analytics_overview.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/comparisons_overview.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/customer_analytics_overview.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/financial_analytics_overview.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/performance_targets_overview.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/product_analytics_overview.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/sales_analytics_overview.dart';

/// Provides illustrative Analytics sample data matching Stitch previews.
class AnalyticsSampleDataSource {
  const AnalyticsSampleDataSource();

  ComparisonsOverview getSampleComparisons() {
    return const ComparisonsOverview(
      momDeltaDisplay: '+14.2%',
      momValuesDisplay: '4.82M vs 4.22M',
      yoyDeltaDisplay: '+22.8%',
      yoyValuesDisplay: '4.82M vs 3.92M',
      currentYearLabel: '2026',
      previousYearLabel: '2025',
      quarterlyYoy: [
        QuarterlyYoyPoint(
          quarterLabel: 'Q1',
          currentYearScore: 68,
          previousYearScore: 52,
        ),
        QuarterlyYoyPoint(
          quarterLabel: 'Q2',
          currentYearScore: 76,
          previousYearScore: 60,
        ),
        QuarterlyYoyPoint(
          quarterLabel: 'Q3',
          currentYearScore: 82,
          previousYearScore: 64,
        ),
        QuarterlyYoyPoint(
          quarterLabel: 'Q4',
          currentYearScore: 94,
          previousYearScore: 70,
        ),
      ],
      benchmarks: [
        BenchmarkComparisonRow(
          id: 'cmp_1',
          valuePairDisplay: '1.24M / 980K',
        ),
        BenchmarkComparisonRow(
          id: 'cmp_2',
          valuePairDisplay: '1.42M / 940K',
        ),
      ],
    );
  }

  PerformanceTargetsOverview getSamplePerformanceTargets() {
    return const PerformanceTargetsOverview(
      achievementRatio: 0.884,
      achievementPercentDisplay: '88.4%',
      achievementFractionDisplay: '4.82M / 5.45M',
      milestones: [
        TargetMilestoneItem(
          id: 'revenue',
          percentDisplay: '92%',
          progressRatio: 11 / 12,
          fractionDisplay: '4.82M / 5.20M',
          tone: 'success',
        ),
        TargetMilestoneItem(
          id: 'net_profit',
          percentDisplay: '86%',
          progressRatio: 5 / 6,
          fractionDisplay: '1.18M / 1.37M',
          tone: 'primary',
        ),
        TargetMilestoneItem(
          id: 'branch_expansion',
          percentDisplay: '67%',
          progressRatio: 2 / 3,
          fractionDisplay: '2 / 3 Branches',
          tone: 'warning',
        ),
      ],
    );
  }

  FinancialAnalyticsOverview getSampleFinancialAnalytics() {
    return const FinancialAnalyticsOverview(
      grossProfitDisplay: '2.14M',
      grossMarginDisplay: '44.4%',
      netProfitDisplay: '1.18M',
      netMarginDisplay: '24.5%',
      opMarginDisplay: '28.1%',
      opMarginDeltaDisplay: '+2.4%',
      revVsExpPoints: [
        FinancialRevExpPoint(
          monthLabel: 'Sep',
          revenueScore: 68,
          expenseScore: 46,
        ),
        FinancialRevExpPoint(
          monthLabel: 'Oct',
          revenueScore: 76,
          expenseScore: 50,
        ),
        FinancialRevExpPoint(
          monthLabel: 'Nov',
          revenueScore: 82,
          expenseScore: 54,
        ),
        FinancialRevExpPoint(
          monthLabel: 'Dec',
          revenueScore: 92,
          expenseScore: 60,
        ),
      ],
      waterfallSteps: [
        FinancialWaterfallStep(
          label: 'Rev',
          valueDisplay: '4.82M',
          startRatio: 0.0,
          endRatio: 1.0,
          colorKey: 'primary',
        ),
        FinancialWaterfallStep(
          label: 'COGS',
          valueDisplay: '-2.68M',
          startRatio: 0.45,
          endRatio: 1.0,
          colorKey: 'danger',
        ),
        FinancialWaterfallStep(
          label: 'Gross',
          valueDisplay: '2.14M',
          startRatio: 0.0,
          endRatio: 0.45,
          colorKey: 'navy',
        ),
        FinancialWaterfallStep(
          label: 'OpEx',
          valueDisplay: '-0.96M',
          startRatio: 0.25,
          endRatio: 0.45,
          colorKey: 'warning',
        ),
        FinancialWaterfallStep(
          label: 'Net',
          valueDisplay: '1.18M',
          startRatio: 0.0,
          endRatio: 0.25,
          colorKey: 'success',
          isHighlightedLabel: true,
        ),
      ],
      cashFlowNetDisplay: '+1.04M',
      cashFlowMonths: ['Aug', 'Sep', 'Oct', 'Nov', 'Dec'],
      cashFlowValues: [0.18, 0.36, 0.30, 0.58, 0.76],
    );
  }

  CustomerAnalyticsOverview getSampleCustomerAnalytics() {
    return const CustomerAnalyticsOverview(
      returningPercent: 64,
      newCustomerPercent: 36,
      segments: [
        CustomerSegmentEntry(
          id: 'vip',
          metricDisplay: '18% • 2.1M',
          fillRatio: 0.25,
          colorKey: 'navy',
        ),
        CustomerSegmentEntry(
          id: 'regular',
          metricDisplay: '46% • 1.8M',
          fillRatio: 0.50,
          colorKey: 'primary',
        ),
        CustomerSegmentEntry(
          id: 'occasional',
          metricDisplay: '36% • 0.9M',
          fillRatio: 0.33,
          colorKey: 'success',
        ),
      ],
      funnelStages: [
        CustomerFunnelStage(
          id: 'inquiries',
          countDisplay: '42,500',
          widthFactor: 1.0,
          colorKey: 'primary',
        ),
        CustomerFunnelStage(
          id: 'qualified',
          countDisplay: '19,800',
          widthFactor: 0.80,
          colorKey: 'navy',
        ),
        CustomerFunnelStage(
          id: 'converted',
          countDisplay: '11,420',
          widthFactor: 0.60,
          colorKey: 'success',
        ),
      ],
      retentionRateDisplay: '78.4%',
      retentionMonths: ['Aug', 'Sep', 'Oct', 'Nov', 'Dec'],
      retentionTrendValues: [0.22, 0.31, 0.45, 0.63, 0.78],
    );
  }

  ProductAnalyticsOverview getSampleProductAnalytics() {
    return const ProductAnalyticsOverview(
      topProducts: [
        ProductPerformanceEntry(
          id: 'p1',
          metricDisplay: '1.42M (+21%)',
          isPositive: true,
        ),
        ProductPerformanceEntry(
          id: 'p2',
          metricDisplay: '940K (+14%)',
          isPositive: true,
        ),
      ],
      bottomProducts: [
        ProductPerformanceEntry(
          id: 'p3',
          metricDisplay: '185K (-9%)',
          isPositive: false,
        ),
      ],
      categoryCenterLabel: '3 Cats',
      categorySlices: [
        ProductCategorySlice(id: 'res', percentage: 52, colorKey: 'primary'),
        ProductCategorySlice(id: 'com', percentage: 30, colorKey: 'navy'),
        ProductCategorySlice(id: 'off', percentage: 18, colorKey: 'warning'),
      ],
      treemapTopRow: [
        ProductTreemapTile(
          title: 'Residential A',
          subtitleOrInline: '38%',
          flexWeight: 190,
          colorKey: 'primary',
        ),
        ProductTreemapTile(
          title: 'Commercial B',
          subtitleOrInline: '28%',
          flexWeight: 144,
          colorKey: 'navy',
        ),
      ],
      treemapBottomRow: [
        ProductTreemapTile(
          title: 'Villas C • 16%',
          subtitleOrInline: '',
          flexWeight: 120,
          colorKey: 'success',
        ),
        ProductTreemapTile(
          title: 'Retail • 11%',
          subtitleOrInline: '',
          flexWeight: 114,
          colorKey: 'slateBlue',
        ),
        ProductTreemapTile(
          title: 'Office • 7%',
          subtitleOrInline: '',
          flexWeight: 94,
          colorKey: 'warning',
        ),
      ],
      trendMonths: ['Aug', 'Sep', 'Oct', 'Nov', 'Dec'],
      residentialTrend: [0.24, 0.40, 0.52, 0.68, 0.82],
      commercialTrend: [0.14, 0.22, 0.30, 0.42, 0.52],
      officeTrend: [0.08, 0.12, 0.08, 0.16, 0.20],
    );
  }

  BranchAnalyticsOverview getSampleBranchAnalytics() {
    return const BranchAnalyticsOverview(
      rankedBranches: [
        RankedBranchEntry(
          id: 'rank_1',
          revenueDisplay: '1.24M',
          fillRatio: 1.0,
          colorKey: 'primary',
        ),
        RankedBranchEntry(
          id: 'rank_2',
          revenueDisplay: '980K',
          fillRatio: 0.80,
          colorKey: 'primary',
        ),
        RankedBranchEntry(
          id: 'rank_3',
          revenueDisplay: '760K',
          fillRatio: 0.60,
          colorKey: 'primary',
        ),
        RankedBranchEntry(
          id: 'rank_4',
          revenueDisplay: '640K',
          fillRatio: 0.50,
          colorKey: 'navy',
        ),
        RankedBranchEntry(
          id: 'rank_5',
          revenueDisplay: '310K',
          fillRatio: 0.25,
          colorKey: 'danger',
        ),
      ],
      actualVsTarget: [
        BranchTargetComparison(
          code: 'RUH-N',
          actualScore: 86,
          targetScore: 72,
          isUnderTarget: false,
        ),
        BranchTargetComparison(
          code: 'JED',
          actualScore: 68,
          targetScore: 62,
          isUnderTarget: false,
        ),
        BranchTargetComparison(
          code: 'KHB',
          actualScore: 54,
          targetScore: 58,
          isUnderTarget: false,
        ),
        BranchTargetComparison(
          code: 'DMM',
          actualScore: 34,
          targetScore: 52,
          isUnderTarget: true,
        ),
      ],
      totalContributionDisplay: '4.82M',
      regionalContributions: [
        RegionalContributionSlice(
          id: 'central',
          percentage: 45,
          colorKey: 'primary',
        ),
        RegionalContributionSlice(
          id: 'west',
          percentage: 30,
          colorKey: 'navy',
        ),
        RegionalContributionSlice(
          id: 'east',
          percentage: 25,
          colorKey: 'success',
        ),
      ],
      heatmapRows: [
        BranchHeatmapRow(
          cityId: 'riyadh',
          cells: [
            HeatmapCellValue(
              valueDisplay: '96%',
              tone: BranchHeatmapTone.success,
            ),
            HeatmapCellValue(
              valueDisplay: '92%',
              tone: BranchHeatmapTone.success,
            ),
            HeatmapCellValue(
              valueDisplay: '98%',
              tone: BranchHeatmapTone.primary,
            ),
            HeatmapCellValue(
              valueDisplay: '108%',
              tone: BranchHeatmapTone.success,
            ),
          ],
        ),
        BranchHeatmapRow(
          cityId: 'jeddah',
          cells: [
            HeatmapCellValue(
              valueDisplay: '88%',
              tone: BranchHeatmapTone.primary,
            ),
            HeatmapCellValue(
              valueDisplay: '90%',
              tone: BranchHeatmapTone.success,
            ),
            HeatmapCellValue(
              valueDisplay: '85%',
              tone: BranchHeatmapTone.primary,
            ),
            HeatmapCellValue(
              valueDisplay: '102%',
              tone: BranchHeatmapTone.success,
            ),
          ],
        ),
        BranchHeatmapRow(
          cityId: 'dammam',
          cells: [
            HeatmapCellValue(
              valueDisplay: '64%',
              tone: BranchHeatmapTone.danger,
            ),
            HeatmapCellValue(
              valueDisplay: '72%',
              tone: BranchHeatmapTone.warning,
            ),
            HeatmapCellValue(
              valueDisplay: '61%',
              tone: BranchHeatmapTone.danger,
            ),
            HeatmapCellValue(
              valueDisplay: '68%',
              tone: BranchHeatmapTone.danger,
            ),
          ],
        ),
      ],
    );
  }

  SalesAnalyticsOverview getSampleSalesAnalytics({
    required AnalyticsDateRange dateRange,
    required AnalyticsBranchFilter branchFilter,
  }) {
    return const SalesAnalyticsOverview(
      revenueDisplay: '4.82M',
      revenueDeltaDisplay: '+14.2%',
      ordersDisplay: '18,420',
      ordersDeltaDisplay: '+6.4%',
      avgOrderDisplay: '261.7',
      avgOrderDeltaDisplay: '+3.8%',
      weeklyTrends: [
        SalesTrendPoint(label: 'W1', valueMillions: 0.56),
        SalesTrendPoint(label: 'W2', valueMillions: 0.78),
        SalesTrendPoint(label: 'W3', valueMillions: 0.92),
        SalesTrendPoint(label: 'W4', valueMillions: 1.14),
        SalesTrendPoint(label: 'W5', valueMillions: 1.36),
      ],
      cumulativeGrowth: [
        RevenueGrowthPoint(label: 'Jul', valueMillions: 0.45),
        RevenueGrowthPoint(label: 'Aug', valueMillions: 1.20),
        RevenueGrowthPoint(label: 'Sep', valueMillions: 2.05),
        RevenueGrowthPoint(label: 'Oct', valueMillions: 3.10),
        RevenueGrowthPoint(label: 'Nov', valueMillions: 4.00),
        RevenueGrowthPoint(label: 'Dec', valueMillions: 5.00),
      ],
      growthBadgeDisplay: '+14.2%',
      channelBars: [
        ChannelSalesItem(
          channelLabel: 'Direct',
          valueMillions: 2.4,
          valueDisplay: '2.4M',
          colorKey: 'primary',
        ),
        ChannelSalesItem(
          channelLabel: 'B2B',
          valueMillions: 1.3,
          valueDisplay: '1.3M',
          colorKey: 'navy',
        ),
        ChannelSalesItem(
          channelLabel: 'App',
          valueMillions: 0.7,
          valueDisplay: '0.7M',
          colorKey: 'success',
        ),
        ChannelSalesItem(
          channelLabel: 'Partner',
          valueMillions: 0.4,
          valueDisplay: '0.4M',
          colorKey: 'slate',
        ),
      ],
      paymentDistribution: [
        PaymentMethodShare(id: 'mada', percentage: 48, colorKey: 'primary'),
        PaymentMethodShare(id: 'card', percentage: 29, colorKey: 'navy'),
        PaymentMethodShare(id: 'transfer', percentage: 15, colorKey: 'success'),
        PaymentMethodShare(id: 'cash', percentage: 8, colorKey: 'warning'),
      ],
    );
  }
}
