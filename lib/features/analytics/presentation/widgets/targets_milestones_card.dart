import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/performance_targets_overview.dart';
import 'package:remas_land_executive_insights/themes/app_colors.dart';
import 'package:remas_land_executive_insights/themes/app_typography.dart';

/// Progress & Status Indicators card matching the Stitch Performance & Targets design.
class TargetsMilestonesCard extends StatelessWidget {
  const TargetsMilestonesCard({
    required this.milestones,
    super.key,
  });

  final List<TargetMilestoneItem> milestones;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final semantic = context.semanticColors;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final isDark = context.theme.brightness == Brightness.dark;

    String labelForId(String id) => switch (id) {
          'revenue' => l10n.targetsRevenueMilestone,
          'net_profit' => l10n.targetsNetProfitMilestone,
          'branch_expansion' => l10n.targetsBranchExpansionMilestone,
          _ => id,
        };

    (Color badgeBg, Color badgeFg, Color barColor) colorsForTone(String tone) =>
        switch (tone) {
          'success' => (
              semantic.successSoft,
              semantic.onSuccessSoft,
              AppColors.success,
            ),
          'primary' => (
              AppColors.primaryBlue,
              const Color(0xFFE9EEFF),
              AppColors.primaryBlue,
            ),
          'warning' => (
              semantic.warningSoft,
              semantic.onWarningSoft,
              AppColors.warningOrange,
            ),
          _ => (
              AppColors.primaryBlue,
              const Color(0xFFE9EEFF),
              AppColors.primaryBlue,
            ),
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
            l10n.targetsMilestonesTitle,
            style: textTheme.titleMedium?.copyWith(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 16),
          for (var i = 0; i < milestones.length; i++) ...[
            if (i > 0) const SizedBox(height: 16),
            Builder(
              builder: (context) {
                final item = milestones[i];
                final (badgeBg, badgeFg, barColor) = colorsForTone(item.tone);
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            labelForId(item.id),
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
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: badgeBg,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            item.percentDisplay,
                            style: AppTypography.kpiStyle(
                              context,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: badgeFg,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(999),
                      child: LinearProgressIndicator(
                        value: item.progressRatio,
                        minHeight: 8,
                        backgroundColor: semantic.dashboardSurfaceHigh,
                        valueColor: AlwaysStoppedAnimation<Color>(barColor),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.fractionDisplay,
                      style: AppTypography.kpiStyle(
                        context,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        ],
      ),
    );
  }
}
