import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/product_analytics_overview.dart';
import 'package:remas_land_executive_insights/themes/app_colors.dart';
import 'package:remas_land_executive_insights/themes/app_typography.dart';

/// Product Contribution Treemap card built natively with responsive proportional flex tiles.
class ProductTreemapCard extends StatelessWidget {
  const ProductTreemapCard({
    required this.topRow,
    required this.bottomRow,
    super.key,
  });

  final List<ProductTreemapTile> topRow;
  final List<ProductTreemapTile> bottomRow;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final semantic = context.semanticColors;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final isDark = context.theme.brightness == Brightness.dark;

    Color colorForKey(String key) => switch (key) {
          'primary' => AppColors.primaryBlue,
          'navy' => isDark ? const Color(0xFF1B3A63) : AppColors.deepNavy,
          'success' => AppColors.success,
          'slateBlue' => const Color(0xFF4C5F7F),
          'warning' => AppColors.warningOrange,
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
          Text(
            l10n.productTreemapTitle,
            style: textTheme.titleMedium?.copyWith(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 12),
          Directionality(
            textDirection: TextDirection.ltr,
            child: Column(
              children: [
                SizedBox(
                  height: 96,
                  child: Row(
                    children: [
                      for (var i = 0; i < topRow.length; i++) ...[
                        if (i > 0) const SizedBox(width: 6),
                        Expanded(
                          flex: topRow[i].flexWeight,
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: colorForKey(topRow[i].colorKey),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  topRow[i].title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTypography.kpiStyle(
                                    context,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.white,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  topRow[i].subtitleOrInline,
                                  style: AppTypography.kpiStyle(
                                    context,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w500,
                                    color: const Color(0xFFE9EEFF),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 6),
                SizedBox(
                  height: 48,
                  child: Row(
                    children: [
                      for (var i = 0; i < bottomRow.length; i++) ...[
                        if (i > 0) const SizedBox(width: 6),
                        Expanded(
                          flex: bottomRow[i].flexWeight,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            alignment: Alignment.centerLeft,
                            decoration: BoxDecoration(
                              color: colorForKey(bottomRow[i].colorKey),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: Alignment.centerLeft,
                              child: Text(
                                bottomRow[i].title,
                                style: AppTypography.kpiStyle(
                                  context,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
