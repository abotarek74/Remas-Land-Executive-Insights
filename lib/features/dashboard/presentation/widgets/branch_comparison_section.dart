import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/features/dashboard/domain/entities/executive_overview.dart';
import 'package:remas_land_executive_insights/themes/app_colors.dart';
import 'package:remas_land_executive_insights/themes/app_typography.dart';

/// Branch performance comparison section (Top Performing vs. Needs Attention).
class BranchComparisonSection extends StatelessWidget {
  const BranchComparisonSection({
    required this.topBranches,
    required this.attentionBranches,
    required this.onViewAllTap,
    super.key,
  });

  final List<BranchPerformanceItem> topBranches;
  final List<BranchPerformanceItem> attentionBranches;
  final VoidCallback onViewAllTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final semantic = context.semanticColors;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final isDark = context.theme.brightness == Brightness.dark;

    String localizeBranchName(String id) {
      switch (id) {
        case 'riyadh_north':
          return l10n.branchRiyadhNorth;
        case 'jeddah_corniche':
          return l10n.branchJeddahCorniche;
        case 'dammam_waterfront':
          return l10n.branchDammamWaterfront;
        case 'makkah_aziziyah':
          return l10n.branchMakkahAziziyah;
        default:
          return id;
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                l10n.branchCompareTitle,
                style: textTheme.titleMedium?.copyWith(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: colorScheme.onSurface,
                ),
              ),
            ),
            InkWell(
              key: const Key('branch_view_all_link'),
              onTap: onViewAllTap,
              borderRadius: BorderRadius.circular(8),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                child: Text(
                  l10n.viewAll,
                  style: textTheme.labelMedium?.copyWith(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: semantic.dashboardPrimaryText,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: semantic.dashboardCard,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: semantic.dashboardBorder),
            boxShadow: [
              BoxShadow(
                color: AppColors.deepNavyDark
                    .withValues(alpha: isDark ? 0.25 : 0.04),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _GroupHeader(
                dotColor: AppColors.success,
                label: l10n.topBranches,
                textColor: semantic.success,
              ),
              const SizedBox(height: 12),
              for (var i = 0; i < topBranches.length; i++) ...[
                if (i > 0) const SizedBox(height: 12),
                _BranchRow(
                  name: localizeBranchName(topBranches[i].id),
                  item: topBranches[i],
                ),
              ],
              const SizedBox(height: 16),
              Divider(color: semantic.dashboardBorder, height: 1),
              const SizedBox(height: 16),
              _GroupHeader(
                dotColor: AppColors.danger,
                label: l10n.lowBranches,
                textColor: semantic.danger,
              ),
              const SizedBox(height: 12),
              for (var i = 0; i < attentionBranches.length; i++) ...[
                if (i > 0) const SizedBox(height: 12),
                _BranchRow(
                  name: localizeBranchName(attentionBranches[i].id),
                  item: attentionBranches[i],
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _GroupHeader extends StatelessWidget {
  const _GroupHeader({
    required this.dotColor,
    required this.label,
    required this.textColor,
  });

  final Color dotColor;
  final String label;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: context.textTheme.labelSmall?.copyWith(
            color: textColor,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _BranchRow extends StatelessWidget {
  const _BranchRow({
    required this.name,
    required this.item,
  });

  final String name;
  final BranchPerformanceItem item;

  @override
  Widget build(BuildContext context) {
    final semantic = context.semanticColors;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    final (Color badgeBg, Color badgeFg, Color barColor) = switch (item.tone) {
      BranchPerformanceTone.positive => (
          semantic.successSoft,
          semantic.onSuccessSoft,
          AppColors.success,
        ),
      BranchPerformanceTone.negative => (
          semantic.dangerSoft,
          semantic.onDangerSoft,
          AppColors.danger,
        ),
      BranchPerformanceTone.warning => (
          semantic.warningSoft,
          semantic.onWarningSoft,
          AppColors.warningOrange,
        ),
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                name,
                style: textTheme.titleSmall?.copyWith(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: colorScheme.onSurface,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              item.revenueDisplay,
              style: AppTypography.kpiStyle(
                context,
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: colorScheme.onSurface,
              ),
            ),
            const SizedBox(width: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: badgeBg,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                item.deltaDisplay,
                style: AppTypography.kpiStyle(
                  context,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: badgeFg,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: LinearProgressIndicator(
            value: item.progressRatio,
            minHeight: 6,
            backgroundColor: semantic.dashboardSurfaceHigh,
            valueColor: AlwaysStoppedAnimation<Color>(barColor),
          ),
        ),
      ],
    );
  }
}
