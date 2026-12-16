import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/product_analytics_overview.dart';
import 'package:remas_land_executive_insights/themes/app_colors.dart';
import 'package:remas_land_executive_insights/themes/app_typography.dart';

/// Top & Bottom Selling Products card matching the Stitch Product Analytics design.
class ProductTopBottomCard extends StatelessWidget {
  const ProductTopBottomCard({
    required this.topProducts,
    required this.bottomProducts,
    super.key,
  });

  final List<ProductPerformanceEntry> topProducts;
  final List<ProductPerformanceEntry> bottomProducts;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final semantic = context.semanticColors;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final isDark = context.theme.brightness == Brightness.dark;

    String nameForId(String id) => switch (id) {
          'p1' => l10n.productName1,
          'p2' => l10n.productName2,
          'p3' => l10n.productName3,
          _ => id,
        };

    Widget buildRow(ProductPerformanceEntry entry) {
      final dotColor =
          entry.isPositive ? AppColors.success : AppColors.danger;
      final valueColor = entry.isPositive ? semantic.success : semantic.danger;

      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: dotColor,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    nameForId(entry.id),
                    style: textTheme.titleSmall?.copyWith(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: colorScheme.onSurface,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            entry.metricDisplay,
            style: AppTypography.kpiStyle(
              context,
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: valueColor,
            ),
          ),
        ],
      );
    }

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
            l10n.productTopBottomTitle,
            style: textTheme.titleMedium?.copyWith(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 16),
          for (var i = 0; i < topProducts.length; i++) ...[
            if (i > 0) const SizedBox(height: 12),
            buildRow(topProducts[i]),
          ],
          const SizedBox(height: 12),
          Divider(color: semantic.dashboardBorder, height: 1),
          const SizedBox(height: 12),
          for (var i = 0; i < bottomProducts.length; i++) ...[
            if (i > 0) const SizedBox(height: 12),
            buildRow(bottomProducts[i]),
          ],
        ],
      ),
    );
  }
}
