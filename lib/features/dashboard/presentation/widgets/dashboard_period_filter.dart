import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/features/dashboard/domain/entities/executive_overview.dart';
import 'package:remas_land_executive_insights/themes/app_colors.dart';

/// Horizontal scrollable period filter bar on the Executive Overview screen.
class DashboardPeriodFilter extends StatelessWidget {
  const DashboardPeriodFilter({
    required this.selectedPeriod,
    required this.onSelectPeriod,
    super.key,
  });

  final DashboardPeriod selectedPeriod;
  final ValueChanged<DashboardPeriod> onSelectPeriod;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final semantic = context.semanticColors;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    final items = <(DashboardPeriod, String, IconData?)>[
      (DashboardPeriod.today, l10n.periodToday, null),
      (DashboardPeriod.week, l10n.periodWeek, null),
      (DashboardPeriod.month, l10n.periodMonth, null),
      (DashboardPeriod.year, l10n.periodYear, null),
      (DashboardPeriod.custom, l10n.periodCustom, Icons.calendar_today_outlined),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0) const SizedBox(width: 6),
            Builder(
              builder: (context) {
                final (period, label, icon) = items[i];
                final isSelected = period == selectedPeriod;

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
                    key: Key('period_chip_${period.name}'),
                    borderRadius: BorderRadius.circular(999),
                    onTap: () => onSelectPeriod(period),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 7,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (icon != null) ...[
                            Icon(
                              icon,
                              size: 14,
                              color: isSelected
                                  ? const Color(0xFFE9EEFF)
                                  : colorScheme.onSurfaceVariant,
                            ),
                            const SizedBox(width: 5),
                          ],
                          Text(
                            label,
                            style: textTheme.labelMedium?.copyWith(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: isSelected
                                  ? const Color(0xFFE9EEFF)
                                  : colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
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
