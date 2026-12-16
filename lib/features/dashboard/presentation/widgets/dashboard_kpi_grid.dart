import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/features/dashboard/domain/entities/executive_overview.dart';
import 'package:remas_land_executive_insights/shared/widgets/app_kpi_card.dart';
import 'package:remas_land_executive_insights/themes/app_typography.dart';

/// 2x2 prominent KPI grid matching the Stitch Executive Overview layout.
class DashboardKpiGrid extends StatelessWidget {
  const DashboardKpiGrid({
    required this.overview,
    super.key,
  });

  final ExecutiveOverview overview;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final semantic = context.semanticColors;
    final colorScheme = context.colorScheme;
    final valueStyle = AppTypography.kpiStyle(
      context,
      fontSize: 24,
      fontWeight: FontWeight.w700,
      color: colorScheme.onSurface,
      height: 1.25,
      letterSpacing: -0.25,
    );

    return Column(
      children: [
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: AppKpiCard(
                  title: l10n.kpiRevenue,
                  value: overview.totalRevenueDisplay,
                  valueStyle: valueStyle,
                  trendLabel: overview.revenueDeltaDisplay,
                  trendDirection: KpiTrendDirection.positive,
                  icon: Icons.payments_outlined,
                  iconBackgroundColor: semantic.dashboardSurfaceLow,
                  iconColor: semantic.dashboardPrimaryText,
                  backgroundColor: semantic.dashboardCard,
                  borderColor: semantic.dashboardBorder,
                  borderRadius: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: AppKpiCard(
                  title: l10n.kpiProfit,
                  value: overview.netProfitDisplay,
                  valueStyle: valueStyle,
                  trendLabel: overview.netProfitDeltaDisplay,
                  trendDirection: KpiTrendDirection.positive,
                  icon: Icons.account_balance_wallet_outlined,
                  iconBackgroundColor: semantic.successSoft,
                  iconColor: semantic.onSuccessSoft,
                  backgroundColor: semantic.dashboardCard,
                  borderColor: semantic.dashboardBorder,
                  borderRadius: 20,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: AppKpiCard(
                  title: l10n.kpiOrders,
                  value: overview.totalOrdersDisplay,
                  valueStyle: valueStyle,
                  trendLabel: overview.ordersDeltaDisplay,
                  trendDirection: KpiTrendDirection.positive,
                  icon: Icons.receipt_long_outlined,
                  iconBackgroundColor: semantic.dashboardSurfaceLow,
                  iconColor: semantic.dashboardPrimaryText,
                  backgroundColor: semantic.dashboardCard,
                  borderColor: semantic.dashboardBorder,
                  borderRadius: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: AppKpiCard(
                  title: l10n.kpiBranches,
                  value: overview.totalBranchesDisplay,
                  valueStyle: valueStyle,
                  trendLabel: l10n.activeBranchesBadge,
                  trendDirection: KpiTrendDirection.neutral,
                  icon: Icons.store_outlined,
                  iconBackgroundColor: semantic.secondaryContainer,
                  iconColor: semantic.onSecondaryContainer,
                  badgeBackgroundColor: semantic.secondaryContainer,
                  badgeForegroundColor: semantic.onSecondaryContainer,
                  backgroundColor: semantic.dashboardCard,
                  borderColor: semantic.dashboardBorder,
                  borderRadius: 20,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
