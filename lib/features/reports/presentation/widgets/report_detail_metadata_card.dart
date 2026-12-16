import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/themes/app_colors.dart';
import 'package:remas_land_executive_insights/themes/app_typography.dart';

/// Report Title, Description & Metadata card matching Stitch Report Details.
class ReportDetailMetadataCard extends StatelessWidget {
  const ReportDetailMetadataCard({
    required this.reportId,
    required this.generationDate,
    super.key,
  });

  final String reportId;
  final String generationDate;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final semantic = context.semanticColors;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final isDark = context.theme.brightness == Brightness.dark;

    final (String category, String title, String period) = switch (reportId) {
      'rep_2' => (l10n.reportsCatFinancial, l10n.rep2Title, l10n.rep2Period),
      'rep_3' => (l10n.reportsCatBranches, l10n.rep3Title, l10n.rep3Period),
      'rep_4' => (l10n.reportsCatSales, l10n.rep4Title, l10n.rep4Period),
      'rep_5' => (l10n.reportsCatProducts, l10n.rep5Title, l10n.rep5Period),
      'rep_6' => (l10n.reportsCatCustomers, l10n.rep6Title, l10n.rep6Period),
      _ => (
          l10n.reportsCatExecutive,
          l10n.rep1Title,
          l10n.reportPeriodNov2026,
        ),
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
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            spacing: 8,
            runSpacing: 6,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 3,
                ),
                decoration: BoxDecoration(
                  color: semantic.secondaryContainer,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  category,
                  style: textTheme.labelSmall?.copyWith(
                    color: semantic.onSecondaryContainer,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 3,
                ),
                decoration: BoxDecoration(
                  color: semantic.successSoft,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  l10n.reportStatusApproved,
                  style: textTheme.labelSmall?.copyWith(
                    color: semantic.onSuccessSoft,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: textTheme.headlineSmall?.copyWith(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: colorScheme.onSurface,
              height: 1.35,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            l10n.reportDetailDesc,
            style: textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 12),
          Divider(color: semantic.dashboardBorder, height: 1),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.reportPeriodLabel,
                      style: textTheme.labelSmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      period,
                      style: textTheme.titleSmall?.copyWith(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: colorScheme.onSurface,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.reportGenDateLabel,
                      style: textTheme.labelSmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      generationDate,
                      style: AppTypography.kpiStyle(
                        context,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: colorScheme.onSurface,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
