import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/comparisons_overview.dart';
import 'package:remas_land_executive_insights/themes/app_colors.dart';
import 'package:remas_land_executive_insights/themes/app_typography.dart';

/// 2-column Month-over-Month and Year-over-Year summary cards.
class ComparisonsSummaryRow extends StatelessWidget {
  const ComparisonsSummaryRow({
    required this.overview,
    super.key,
  });

  final ComparisonsOverview overview;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final semantic = context.semanticColors;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: _SummaryTile(
              label: l10n.comparisonsMomLabel,
              deltaDisplay: overview.momDeltaDisplay,
              deltaColor: semantic.success,
              comparisonDisplay: overview.momValuesDisplay,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _SummaryTile(
              label: l10n.comparisonsYoyLabel,
              deltaDisplay: overview.yoyDeltaDisplay,
              deltaColor: AppColors.primaryBlue,
              comparisonDisplay: overview.yoyValuesDisplay,
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryTile extends StatelessWidget {
  const _SummaryTile({
    required this.label,
    required this.deltaDisplay,
    required this.deltaColor,
    required this.comparisonDisplay,
  });

  final String label;
  final String deltaDisplay;
  final Color deltaColor;
  final String comparisonDisplay;

  @override
  Widget build(BuildContext context) {
    final semantic = context.semanticColors;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final isDark = context.theme.brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: semantic.dashboardCard,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: semantic.dashboardBorder),
        boxShadow: [
          BoxShadow(
            color: AppColors.deepNavyDark.withValues(alpha: isDark ? 0.25 : 0.04),
            blurRadius: 8,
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
            style: textTheme.labelSmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 6),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: Text(
              deltaDisplay,
              style: AppTypography.kpiStyle(
                context,
                fontSize: 28,
                fontWeight: FontWeight.w700,
                color: deltaColor,
                height: 1.2,
              ),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            comparisonDisplay,
            style: AppTypography.kpiStyle(
              context,
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
