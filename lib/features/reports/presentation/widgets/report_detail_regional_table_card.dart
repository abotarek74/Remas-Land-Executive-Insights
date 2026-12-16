import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/features/reports/domain/entities/report_detail.dart';
import 'package:remas_land_executive_insights/themes/app_colors.dart';
import 'package:remas_land_executive_insights/themes/app_typography.dart';

/// Regional Performance Breakdown table card inside Report Details.
class ReportDetailRegionalTableCard extends StatelessWidget {
  const ReportDetailRegionalTableCard({
    required this.rows,
    super.key,
  });

  final List<ReportRegionalBreakdownRow> rows;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final semantic = context.semanticColors;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final isDark = context.theme.brightness == Brightness.dark;

    String regionLabel(String id) => switch (id) {
          'riyadh' => l10n.heatmapRiyadh,
          'jeddah' => l10n.heatmapJeddah,
          'dammam' => l10n.heatmapDammam,
          'makkah' => l10n.reportRegionMakkah,
          _ => id,
        };

    Color achColor(String tone) => switch (tone) {
          'success' => semantic.success,
          'danger' => semantic.danger,
          _ => semantic.dashboardPrimaryText,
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
            l10n.reportTableTitle,
            style: textTheme.titleSmall?.copyWith(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Text(
                    l10n.reportColRegion,
                    style: textTheme.labelSmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
                Expanded(
                  child: Text(
                    l10n.reportColRev,
                    textAlign: TextAlign.end,
                    style: textTheme.labelSmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
                Expanded(
                  child: Text(
                    l10n.reportColAch,
                    textAlign: TextAlign.end,
                    style: textTheme.labelSmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ),
          for (final row in rows) ...[
            Divider(color: semantic.dashboardBorder, height: 1),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: Text(
                      regionLabel(row.regionId),
                      style: textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: colorScheme.onSurface,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      row.revenueDisplay,
                      textAlign: TextAlign.end,
                      style: AppTypography.kpiStyle(
                        context,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: colorScheme.onSurface,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      row.achievementDisplay,
                      textAlign: TextAlign.end,
                      style: AppTypography.kpiStyle(
                        context,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: achColor(row.tone),
                      ),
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
