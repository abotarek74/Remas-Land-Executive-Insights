import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/comparisons_overview.dart';
import 'package:remas_land_executive_insights/themes/app_colors.dart';
import 'package:remas_land_executive_insights/themes/app_typography.dart';

/// Branch & Product Benchmarks side-by-side comparison card.
class ComparisonsBenchmarksCard extends StatelessWidget {
  const ComparisonsBenchmarksCard({
    required this.benchmarks,
    super.key,
  });

  final List<BenchmarkComparisonRow> benchmarks;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final semantic = context.semanticColors;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final isDark = context.theme.brightness == Brightness.dark;

    String labelForId(String id) => switch (id) {
          'cmp_1' => l10n.comparisonsRow1,
          'cmp_2' => l10n.comparisonsRow2,
          _ => id,
        };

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
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.comparisonsBenchmarksTitle,
            style: textTheme.titleMedium?.copyWith(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 12),
          for (var i = 0; i < benchmarks.length; i++) ...[
            if (i > 0) Divider(color: semantic.dashboardBorder, height: 1),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      labelForId(benchmarks[i].id),
                      style: textTheme.titleSmall?.copyWith(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: colorScheme.onSurface,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    benchmarks[i].valuePairDisplay,
                    style: AppTypography.kpiStyle(
                      context,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primaryBlue,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
