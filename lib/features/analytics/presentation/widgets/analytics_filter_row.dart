import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/sales_analytics_overview.dart';

/// Date and Branch dropdown filter row matching the Stitch Sales Analytics design.
class AnalyticsFilterRow extends StatelessWidget {
  const AnalyticsFilterRow({
    required this.selectedDateRange,
    required this.selectedBranch,
    required this.onDateRangeChanged,
    required this.onBranchChanged,
    super.key,
  });

  final AnalyticsDateRange selectedDateRange;
  final AnalyticsBranchFilter selectedBranch;
  final ValueChanged<AnalyticsDateRange> onDateRangeChanged;
  final ValueChanged<AnalyticsBranchFilter> onBranchChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final semantic = context.semanticColors;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    String dateLabel(AnalyticsDateRange range) => switch (range) {
          AnalyticsDateRange.month => l10n.periodMonth,
          AnalyticsDateRange.week => l10n.periodWeek,
          AnalyticsDateRange.year => l10n.periodYear,
        };

    String branchLabel(AnalyticsBranchFilter branch) => switch (branch) {
          AnalyticsBranchFilter.all => l10n.analyticsFilterBranchAll,
          AnalyticsBranchFilter.riyadhNorth => l10n.branchRiyadhNorth,
          AnalyticsBranchFilter.jeddahCorniche => l10n.branchJeddahCorniche,
          AnalyticsBranchFilter.dammamWaterfront => l10n.branchDammamWaterfront,
          AnalyticsBranchFilter.makkahAziziyah => l10n.branchMakkahAziziyah,
        };

    return Row(
      children: [
        Expanded(
          child: PopupMenuButton<AnalyticsDateRange>(
            key: const Key('analytics_date_filter_btn'),
            initialValue: selectedDateRange,
            onSelected: onDateRangeChanged,
            color: semantic.dashboardCard,
            itemBuilder: (_) => AnalyticsDateRange.values
                .map(
                  (range) => PopupMenuItem<AnalyticsDateRange>(
                    value: range,
                    child: Text(dateLabel(range)),
                  ),
                )
                .toList(growable: false),
            child: _FilterChipBox(
              icon: Icons.calendar_today_outlined,
              label: dateLabel(selectedDateRange),
              iconColor: semantic.dashboardPrimaryText,
              textColor: colorScheme.onSurface,
              chevronColor: colorScheme.onSurfaceVariant,
              backgroundColor: semantic.dashboardCard,
              borderColor: semantic.dashboardBorder,
              textTheme: textTheme,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: PopupMenuButton<AnalyticsBranchFilter>(
            key: const Key('analytics_branch_filter_btn'),
            initialValue: selectedBranch,
            onSelected: onBranchChanged,
            color: semantic.dashboardCard,
            itemBuilder: (_) => AnalyticsBranchFilter.values
                .map(
                  (branch) => PopupMenuItem<AnalyticsBranchFilter>(
                    value: branch,
                    child: Text(branchLabel(branch)),
                  ),
                )
                .toList(growable: false),
            child: _FilterChipBox(
              icon: Icons.store_outlined,
              label: branchLabel(selectedBranch),
              iconColor: semantic.dashboardPrimaryText,
              textColor: colorScheme.onSurface,
              chevronColor: colorScheme.onSurfaceVariant,
              backgroundColor: semantic.dashboardCard,
              borderColor: semantic.dashboardBorder,
              textTheme: textTheme,
            ),
          ),
        ),
      ],
    );
  }
}

class _FilterChipBox extends StatelessWidget {
  const _FilterChipBox({
    required this.icon,
    required this.label,
    required this.iconColor,
    required this.textColor,
    required this.chevronColor,
    required this.backgroundColor,
    required this.borderColor,
    required this.textTheme,
  });

  final IconData icon;
  final String label;
  final Color iconColor;
  final Color textColor;
  final Color chevronColor;
  final Color backgroundColor;
  final Color borderColor;
  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: iconColor),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: textTheme.labelMedium?.copyWith(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: textColor,
              ),
            ),
          ),
          Icon(Icons.expand_more_rounded, size: 20, color: chevronColor),
        ],
      ),
    );
  }
}
