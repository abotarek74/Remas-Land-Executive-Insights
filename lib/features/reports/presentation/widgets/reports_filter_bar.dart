import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/features/reports/domain/entities/executive_report.dart';
import 'package:remas_land_executive_insights/themes/app_colors.dart';

/// Search bar, date range chips, and report category chips for Reports Center.
class ReportsFilterBar extends StatelessWidget {
  const ReportsFilterBar({
    required this.searchController,
    required this.selectedDate,
    required this.selectedCategory,
    required this.onSearchChanged,
    required this.onDateChanged,
    required this.onCategoryChanged,
    super.key,
  });

  final TextEditingController searchController;
  final ReportDateFilter selectedDate;
  final ReportCategory selectedCategory;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<ReportDateFilter> onDateChanged;
  final ValueChanged<ReportCategory> onCategoryChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final semantic = context.semanticColors;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    final dateOptions = <(ReportDateFilter, String)>[
      (ReportDateFilter.all, l10n.reportsDateAll),
      (ReportDateFilter.month, l10n.reportsDateMonth),
      (ReportDateFilter.quarter, l10n.reportsDateQuarter),
      (ReportDateFilter.year, l10n.reportsDateYear),
    ];

    final categoryOptions = <(ReportCategory, String)>[
      (ReportCategory.all, l10n.reportsCatAll),
      (ReportCategory.sales, l10n.reportsCatSales),
      (ReportCategory.branches, l10n.reportsCatBranches),
      (ReportCategory.financial, l10n.reportsCatFinancial),
      (ReportCategory.products, l10n.reportsCatProducts),
      (ReportCategory.customers, l10n.reportsCatCustomers),
      (ReportCategory.executive, l10n.reportsCatExecutive),
    ];

    final inputBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: semantic.dashboardBorder),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          key: const Key('reports_search_field'),
          controller: searchController,
          onChanged: onSearchChanged,
          style: textTheme.bodyMedium?.copyWith(color: colorScheme.onSurface),
          decoration: InputDecoration(
            hintText: l10n.reportsSearchHint,
            hintStyle: textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
            filled: true,
            fillColor: semantic.dashboardCard,
            prefixIcon: Icon(
              Icons.search_rounded,
              color: colorScheme.onSurfaceVariant,
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 12,
            ),
            border: inputBorder,
            enabledBorder: inputBorder,
            focusedBorder: inputBorder.copyWith(
              borderSide: const BorderSide(
                color: AppColors.primaryBlue,
                width: 1.5,
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              Icon(
                Icons.date_range_outlined,
                size: 18,
                color: colorScheme.onSurfaceVariant,
              ),
              const SizedBox(width: 6),
              for (var i = 0; i < dateOptions.length; i++) ...[
                if (i > 0) const SizedBox(width: 6),
                Builder(
                  builder: (context) {
                    final (dateKey, label) = dateOptions[i];
                    final isSelected = dateKey == selectedDate;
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
                        key: Key('reports_date_chip_${dateKey.name}'),
                        borderRadius: BorderRadius.circular(999),
                        onTap: () => onDateChanged(dateKey),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 5,
                          ),
                          child: Text(
                            label,
                            style: textTheme.labelSmall?.copyWith(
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
        ),
        const SizedBox(height: 20),
        Text(
          l10n.reportsCategoriesTitle,
          style: textTheme.labelMedium?.copyWith(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 8),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              for (var i = 0; i < categoryOptions.length; i++) ...[
                if (i > 0) const SizedBox(width: 6),
                Builder(
                  builder: (context) {
                    final (catKey, label) = categoryOptions[i];
                    final isSelected = catKey == selectedCategory;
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
                        key: Key('reports_cat_chip_${catKey.name}'),
                        borderRadius: BorderRadius.circular(999),
                        onTap: () => onCategoryChanged(catKey),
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
        ),
      ],
    );
  }
}
