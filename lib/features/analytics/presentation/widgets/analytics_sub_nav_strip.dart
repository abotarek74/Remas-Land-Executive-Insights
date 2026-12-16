import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/sales_analytics_overview.dart';
import 'package:remas_land_executive_insights/themes/app_colors.dart';

/// Horizontal Analytics sub-navigation strip matching the Stitch design.
class AnalyticsSubNavStrip extends StatelessWidget {
  const AnalyticsSubNavStrip({
    required this.activeTab,
    required this.onTabSelected,
    super.key,
  });

  final AnalyticsSectionTab activeTab;
  final ValueChanged<AnalyticsSectionTab> onTabSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final semantic = context.semanticColors;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    final tabs = <(AnalyticsSectionTab, String)>[
      (AnalyticsSectionTab.sales, l10n.analyticsTabSales),
      (AnalyticsSectionTab.branches, l10n.analyticsTabBranches),
      (AnalyticsSectionTab.products, l10n.analyticsTabProducts),
      (AnalyticsSectionTab.customers, l10n.analyticsTabCustomers),
      (AnalyticsSectionTab.financial, l10n.analyticsTabFinancial),
      (AnalyticsSectionTab.targets, l10n.analyticsTabTargets),
      (AnalyticsSectionTab.compare, l10n.analyticsTabCompare),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (var i = 0; i < tabs.length; i++) ...[
            if (i > 0) const SizedBox(width: 6),
            Builder(
              builder: (context) {
                final (tab, label) = tabs[i];
                final isSelected = tab == activeTab;

                return Material(
                  color: isSelected
                      ? AppColors.primaryBlue
                      : semantic.dashboardCard,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(999),
                    side: isSelected
                        ? BorderSide.none
                        : BorderSide(color: semantic.dashboardBorder),
                  ),
                  child: InkWell(
                    key: Key('analytics_subtab_${tab.name}'),
                    borderRadius: BorderRadius.circular(999),
                    onTap: () => onTabSelected(tab),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 7,
                      ),
                      child: Text(
                        label,
                        style: textTheme.labelMedium?.copyWith(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: isSelected
                              ? const Color(0xFFE9EEFF)
                              : colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ],
      ),
    );
  }
}
