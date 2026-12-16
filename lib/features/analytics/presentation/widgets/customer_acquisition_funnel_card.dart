import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/customer_analytics_overview.dart';
import 'package:remas_land_executive_insights/themes/app_colors.dart';
import 'package:remas_land_executive_insights/themes/app_typography.dart';

/// Customer Acquisition Funnel card with centered tapering stage bars.
class CustomerAcquisitionFunnelCard extends StatelessWidget {
  const CustomerAcquisitionFunnelCard({
    required this.stages,
    super.key,
  });

  final List<CustomerFunnelStage> stages;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final semantic = context.semanticColors;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final isDark = context.theme.brightness == Brightness.dark;

    String labelForId(String id) => switch (id) {
          'inquiries' => l10n.customerFunnelInquiries,
          'qualified' => l10n.customerFunnelQualified,
          'converted' => l10n.customerFunnelConverted,
          _ => id,
        };

    (Color bg, Color fg) colorsForKey(String key) => switch (key) {
          'primary' => (AppColors.primaryBlue, const Color(0xFFE9EEFF)),
          'navy' => (
              isDark ? const Color(0xFF1B3A63) : AppColors.deepNavy,
              AppColors.white,
            ),
          'success' => (
              isDark ? AppColors.darkSuccessContainer : AppColors.lightSuccess,
              isDark ? AppColors.darkOnSuccessContainer : AppColors.white,
            ),
          _ => (AppColors.primaryBlue, AppColors.white),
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
            l10n.customerFunnelTitle,
            style: textTheme.titleMedium?.copyWith(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 12),
          for (var i = 0; i < stages.length; i++) ...[
            if (i > 0) const SizedBox(height: 6),
            Center(
              child: FractionallySizedBox(
                widthFactor: stages[i].widthFactor,
                child: Builder(
                  builder: (context) {
                    final (bg, fg) = colorsForKey(stages[i].colorKey);
                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 9,
                      ),
                      decoration: BoxDecoration(
                        color: bg,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            child: Text(
                              labelForId(stages[i].id),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: textTheme.labelMedium?.copyWith(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: fg,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            stages[i].countDisplay,
                            style: AppTypography.kpiStyle(
                              context,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: fg,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
