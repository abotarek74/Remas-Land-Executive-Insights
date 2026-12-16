import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/financial_analytics_overview.dart';
import 'package:remas_land_executive_insights/themes/app_colors.dart';
import 'package:remas_land_executive_insights/themes/app_typography.dart';

/// 3-column Financial KPI strip (Gross Profit, Net Profit, Operating Margin).
class FinancialKpiStrip extends StatelessWidget {
  const FinancialKpiStrip({
    required this.overview,
    super.key,
  });

  final FinancialAnalyticsOverview overview;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final semantic = context.semanticColors;
    final colorScheme = context.colorScheme;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: _FinKpiCard(
              label: l10n.financialGrossProfit,
              value: overview.grossProfitDisplay,
              valueColor: colorScheme.onSurface,
              subValue: overview.grossMarginDisplay,
              subColor: semantic.success,
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: _FinKpiCard(
              label: l10n.financialNetProfit,
              value: overview.netProfitDisplay,
              valueColor: colorScheme.onSurface,
              subValue: overview.netMarginDisplay,
              subColor: semantic.success,
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: _FinKpiCard(
              label: l10n.financialOpMargin,
              value: overview.opMarginDisplay,
              valueColor: AppColors.primaryBlue,
              subValue: overview.opMarginDeltaDisplay,
              subColor: semantic.success,
            ),
          ),
        ],
      ),
    );
  }
}

class _FinKpiCard extends StatelessWidget {
  const _FinKpiCard({
    required this.label,
    required this.value,
    required this.valueColor,
    required this.subValue,
    required this.subColor,
  });

  final String label;
  final String value;
  final Color valueColor;
  final String subValue;
  final Color subColor;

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
                color: valueColor,
              ),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            subValue,
            style: AppTypography.kpiStyle(
              context,
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: subColor,
            ),
          ),
        ],
      ),
    );
  }
}
