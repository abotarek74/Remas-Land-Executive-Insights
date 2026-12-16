import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';

/// Key Executive Findings summary card inside Report Details.
class ReportDetailFindingsCard extends StatelessWidget {
  const ReportDetailFindingsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final semantic = context.semanticColors;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    final findings = <(IconData, Color, String)>[
      (Icons.check_circle_outline_rounded, semantic.success, l10n.reportFinding1),
      (
        Icons.trending_up_rounded,
        semantic.dashboardPrimaryText,
        l10n.reportFinding2,
      ),
      (Icons.warning_amber_rounded, semantic.warning, l10n.reportFinding3),
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: semantic.dashboardSurfaceLow,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: semantic.dashboardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(
                Icons.insights_rounded,
                size: 20,
                color: semantic.dashboardPrimaryText,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l10n.reportFindingsTitle,
                  style: textTheme.titleSmall?.copyWith(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: colorScheme.onSurface,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          for (var i = 0; i < findings.length; i++) ...[
            if (i > 0) const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(findings[i].$1, size: 18, color: findings[i].$2),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    findings[i].$3,
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurface,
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
