import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/branch_analytics_overview.dart';
import 'package:remas_land_executive_insights/themes/app_colors.dart';
import 'package:remas_land_executive_insights/themes/app_typography.dart';

/// Branch Performance Heatmap matrix card matching the Stitch Branch Analytics design.
class BranchHeatmapCard extends StatelessWidget {
  const BranchHeatmapCard({
    required this.rows,
    super.key,
  });

  final List<BranchHeatmapRow> rows;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final semantic = context.semanticColors;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final isDark = context.theme.brightness == Brightness.dark;

    String cityName(String id) => switch (id) {
          'riyadh' => l10n.heatmapRiyadh,
          'jeddah' => l10n.heatmapJeddah,
          'dammam' => l10n.heatmapDammam,
          _ => id,
        };

    (Color bg, Color fg) cellColors(BranchHeatmapTone tone) => switch (tone) {
          BranchHeatmapTone.success => (
              semantic.successSoft,
              semantic.onSuccessSoft,
            ),
          BranchHeatmapTone.primary => (
              AppColors.primaryBlue,
              const Color(0xFFE9EEFF),
            ),
          BranchHeatmapTone.warning => (
              semantic.warningSoft,
              semantic.onWarningSoft,
            ),
          BranchHeatmapTone.danger => (
              semantic.dangerSoft,
              semantic.onDangerSoft,
            ),
        };

    final columns = <String>[
      l10n.heatmapRev,
      l10n.heatmapMargin,
      l10n.heatmapOrders,
      l10n.heatmapTarget,
    ];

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
            l10n.branchHeatmapTitle,
            style: textTheme.titleMedium?.copyWith(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Expanded(child: SizedBox.shrink()),
              for (final col in columns) ...[
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    col,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.labelSmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ],
          ),
          for (final row in rows) ...[
            const SizedBox(height: 6),
            Row(
              children: [
                Expanded(
                  child: Text(
                    cityName(row.cityId),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: colorScheme.onSurface,
                    ),
                  ),
                ),
                for (final cell in row.cells) ...[
                  const SizedBox(width: 6),
                  Expanded(
                    child: Builder(
                      builder: (context) {
                        final (bg, fg) = cellColors(cell.tone);
                        return Container(
                          padding: const EdgeInsets.symmetric(vertical: 7),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: bg,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            cell.valueDisplay,
                            style: AppTypography.kpiStyle(
                              context,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: fg,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ],
            ),
          ],
        ],
      ),
    );
  }
}
