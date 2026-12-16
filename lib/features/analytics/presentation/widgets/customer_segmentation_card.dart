import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/customer_analytics_overview.dart';
import 'package:remas_land_executive_insights/themes/app_colors.dart';
import 'package:remas_land_executive_insights/themes/app_typography.dart';

/// Customer Segmentation progress card matching the Stitch Customer Analytics design.
class CustomerSegmentationCard extends StatelessWidget {
  const CustomerSegmentationCard({
    required this.segments,
    super.key,
  });

  final List<CustomerSegmentEntry> segments;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final semantic = context.semanticColors;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final isDark = context.theme.brightness == Brightness.dark;

    String labelForId(String id) => switch (id) {
          'vip' => l10n.customerSegVip,
          'regular' => l10n.customerSegRegular,
          'occasional' => l10n.customerSegOccasional,
          _ => id,
        };

    Color barColorForKey(String key) => switch (key) {
          'navy' => isDark ? AppColors.darkPrimaryToken : AppColors.deepNavy,
          'primary' => AppColors.primaryBlue,
          'success' => isDark ? AppColors.darkSuccessToken : AppColors.success,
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
            l10n.customerSegTitle,
            style: textTheme.titleMedium?.copyWith(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 12),
          for (var i = 0; i < segments.length; i++) ...[
            if (i > 0) const SizedBox(height: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        labelForId(segments[i].id),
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
                      segments[i].metricDisplay,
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
                    value: segments[i].fillRatio,
                    minHeight: 8,
                    backgroundColor: semantic.dashboardSurfaceHigh,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      barColorForKey(segments[i].colorKey),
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
