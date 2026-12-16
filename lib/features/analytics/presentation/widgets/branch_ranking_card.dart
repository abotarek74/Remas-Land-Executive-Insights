import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/branch_analytics_overview.dart';
import 'package:remas_land_executive_insights/themes/app_colors.dart';
import 'package:remas_land_executive_insights/themes/app_typography.dart';

/// Ranked horizontal bar chart card showing top 5 branches by revenue.
class BranchRankingCard extends StatelessWidget {
  const BranchRankingCard({
    required this.entries,
    super.key,
  });

  final List<RankedBranchEntry> entries;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final semantic = context.semanticColors;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final isDark = context.theme.brightness == Brightness.dark;

    String titleForId(String id) => switch (id) {
          'rank_1' => l10n.branchRank1,
          'rank_2' => l10n.branchRank2,
          'rank_3' => l10n.branchRank3,
          'rank_4' => l10n.branchRank4,
          'rank_5' => l10n.branchRank5,
          _ => id,
        };

    Color colorForKey(String key) => switch (key) {
          'primary' => AppColors.primaryBlue,
          'navy' => isDark ? AppColors.darkPrimaryToken : AppColors.deepNavy,
          'danger' => isDark ? AppColors.darkErrorToken : AppColors.danger,
          _ => AppColors.primaryBlue,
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  l10n.branchRankedTitle,
                  style: textTheme.titleMedium?.copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: colorScheme.onSurface,
                  ),
                ),
              ),
              Text(
                l10n.branchTop5,
                style: textTheme.labelSmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          for (var i = 0; i < entries.length; i++) ...[
            if (i > 0) const SizedBox(height: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        titleForId(entries[i].id),
                        style: textTheme.titleSmall?.copyWith(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: colorScheme.onSurface,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      entries[i].revenueDisplay,
                      style: AppTypography.kpiStyle(
                        context,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: colorScheme.onSurface,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    value: entries[i].fillRatio,
                    minHeight: 8,
                    backgroundColor: semantic.dashboardSurfaceHigh,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      colorForKey(entries[i].colorKey),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
