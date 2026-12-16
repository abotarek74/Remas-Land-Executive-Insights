import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/features/reports/domain/entities/executive_report.dart';
import 'package:remas_land_executive_insights/themes/app_colors.dart';
import 'package:remas_land_executive_insights/themes/app_typography.dart';

/// Executive report item card matching the Stitch Reports Center design.
class ReportItemCard extends StatelessWidget {
  const ReportItemCard({
    required this.report,
    required this.onOpenDetails,
    required this.onDownload,
    required this.onShare,
    super.key,
  });

  final ExecutiveReport report;
  final VoidCallback onOpenDetails;
  final VoidCallback onDownload;
  final VoidCallback onShare;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final semantic = context.semanticColors;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final isDark = context.theme.brightness == Brightness.dark;

    final categoryLabel = switch (report.category) {
      ReportCategory.sales => l10n.reportsCatSales,
      ReportCategory.branches => l10n.reportsCatBranches,
      ReportCategory.financial => l10n.reportsCatFinancial,
      ReportCategory.products => l10n.reportsCatProducts,
      ReportCategory.customers => l10n.reportsCatCustomers,
      ReportCategory.executive => l10n.reportsCatExecutive,
      ReportCategory.all => l10n.reportsCatAll,
    };

    final (String title, String periodLabel) = switch (report.id) {
      'rep_1' => (l10n.rep1Title, l10n.rep1Period),
      'rep_2' => (l10n.rep2Title, l10n.rep2Period),
      'rep_3' => (l10n.rep3Title, l10n.rep3Period),
      'rep_4' => (l10n.rep4Title, l10n.rep4Period),
      'rep_5' => (l10n.rep5Title, l10n.rep5Period),
      'rep_6' => (l10n.rep6Title, l10n.rep6Period),
      _ => (report.id, report.publishedDate),
    };

    final isPdf = report.format == ReportFileFormat.pdf;
    final formatLabel = isPdf ? 'PDF' : 'Excel';
    final formatBg = isPdf ? semantic.dangerSoft : semantic.successSoft;
    final formatFg = isPdf ? semantic.onDangerSoft : semantic.onSuccessSoft;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: semantic.dashboardCard,
        borderRadius: BorderRadius.circular(16),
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
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: InkWell(
                  onTap: onOpenDetails,
                  borderRadius: BorderRadius.circular(8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: semantic.secondaryContainer,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              categoryLabel,
                              style: textTheme.labelSmall?.copyWith(
                                color: semantic.onSecondaryContainer,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: formatBg,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              formatLabel,
                              style: AppTypography.kpiStyle(
                                context,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: formatFg,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        title,
                        style: textTheme.titleSmall?.copyWith(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: colorScheme.onSurface,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 10),
              InkWell(
                key: Key('report_open_${report.id}'),
                onTap: onOpenDetails,
                borderRadius: BorderRadius.circular(999),
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: isDark
                        ? semantic.dashboardSurfaceHigh
                        : semantic.dashboardSurfaceLow,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.open_in_new_rounded,
                    size: 18,
                    color: semantic.dashboardPrimaryText,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Divider(color: semantic.dashboardBorder, height: 1),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Wrap(
                  spacing: 14,
                  runSpacing: 6,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.calendar_month_outlined,
                          size: 14,
                          color: colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          periodLabel,
                          style: textTheme.labelSmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.schedule_rounded,
                          size: 14,
                          color: colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          report.publishedDate,
                          style: AppTypography.kpiStyle(
                            context,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              _SquareActionButton(
                buttonKey: Key('report_download_${report.id}'),
                icon: Icons.download_rounded,
                iconColor: semantic.dashboardPrimaryText,
                backgroundColor: isDark
                    ? semantic.dashboardSurfaceHigh
                    : semantic.dashboardSurfaceLow,
                onTap: onDownload,
              ),
              const SizedBox(width: 6),
              _SquareActionButton(
                buttonKey: Key('report_share_${report.id}'),
                icon: Icons.share_outlined,
                iconColor: colorScheme.onSurface,
                backgroundColor: isDark
                    ? semantic.dashboardSurfaceHigh
                    : semantic.dashboardSurfaceLow,
                onTap: onShare,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SquareActionButton extends StatelessWidget {
  const _SquareActionButton({
    required this.buttonKey,
    required this.icon,
    required this.iconColor,
    required this.backgroundColor,
    required this.onTap,
  });

  final Key buttonKey;
  final IconData icon;
  final Color iconColor;
  final Color backgroundColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        key: buttonKey,
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: SizedBox(
          width: 32,
          height: 32,
          child: Icon(icon, size: 17, color: iconColor),
        ),
      ),
    );
  }
}
