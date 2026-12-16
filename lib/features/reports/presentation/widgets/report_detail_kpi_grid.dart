import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/features/reports/domain/entities/report_detail.dart';
import 'package:remas_land_executive_insights/themes/app_typography.dart';

/// 2x2 KPI grid inside Report Details preview.
class ReportDetailKpiGrid extends StatelessWidget {
  const ReportDetailKpiGrid({
    required this.detail,
    super.key,
  });

  final ReportDetail detail;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final semantic = context.semanticColors;

    return Column(
      children: [
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: _CompactKpiBox(
                  label: l10n.kpiRevenue,
                  value: detail.totalRevenueDisplay,
                  delta: detail.revenueDeltaDisplay,
                  deltaColor: semantic.success,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _CompactKpiBox(
                  label: l10n.kpiProfit,
                  value: detail.netProfitDisplay,
                  delta: detail.netProfitDeltaDisplay,
                  deltaColor: semantic.success,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: _CompactKpiBox(
                  label: l10n.reportKpiMarginLabel,
                  value: detail.marginDisplay,
                  delta: detail.marginDeltaDisplay,
                  deltaColor: semantic.dashboardPrimaryText,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _CompactKpiBox(
                  label: l10n.reportKpiTargetAchLabel,
                  value: detail.targetAchDisplay,
                  delta: l10n.reportKpiTargetAchNote,
                  deltaColor: semantic.success,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _CompactKpiBox extends StatelessWidget {
  const _CompactKpiBox({
    required this.label,
    required this.value,
    required this.delta,
    required this.deltaColor,
  });

  final String label;
  final String value;
  final String delta;
  final Color deltaColor;

  @override
  Widget build(BuildContext context) {
    final semantic = context.semanticColors;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: semantic.dashboardCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: semantic.dashboardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: textTheme.labelSmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: AppTypography.kpiStyle(
              context,
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: colorScheme.onSurface,
              height: 1.25,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            delta,
            style: AppTypography.kpiStyle(
              context,
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: deltaColor,
            ),
          ),
        ],
      ),
    );
  }
}
