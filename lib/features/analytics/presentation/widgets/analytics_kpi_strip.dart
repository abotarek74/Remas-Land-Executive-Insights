import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/sales_analytics_overview.dart';
import 'package:remas_land_executive_insights/themes/app_colors.dart';
import 'package:remas_land_executive_insights/themes/app_typography.dart';

/// 3-column Sales KPI strip (Revenue, Orders, Average Order Value).
class AnalyticsKpiStrip extends StatelessWidget {
  const AnalyticsKpiStrip({
    required this.overview,
    super.key,
  });

  final SalesAnalyticsOverview overview;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: _CompactKpiCard(
              label: l10n.analyticsKpiRev,
              value: overview.revenueDisplay,
              delta: overview.revenueDeltaDisplay,
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: _CompactKpiCard(
              label: l10n.analyticsKpiOrders,
              value: overview.ordersDisplay,
              delta: overview.ordersDeltaDisplay,
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: _CompactKpiCard(
              label: l10n.analyticsKpiAov,
              value: overview.avgOrderDisplay,
              delta: overview.avgOrderDeltaDisplay,
            ),
          ),
        ],
      ),
    );
  }
}

class _CompactKpiCard extends StatelessWidget {
  const _CompactKpiCard({
    required this.label,
    required this.value,
    required this.delta,
  });

  final String label;
  final String value;
  final String delta;

  @override
  Widget build(BuildContext context) {
    final semantic = context.semanticColors;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final isDark = context.theme.brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: semantic.dashboardCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: semantic.dashboardBorder),
        boxShadow: [
          BoxShadow(
            color: AppColors.deepNavyDark.withValues(alpha: isDark ? 0.22 : 0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: textTheme.labelSmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: Text(
              value,
              style: AppTypography.kpiStyle(
                context,
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: colorScheme.onSurface,
              ),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            delta,
            style: AppTypography.kpiStyle(
              context,
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: semantic.success,
            ),
          ),
        ],
      ),
    );
  }
}
