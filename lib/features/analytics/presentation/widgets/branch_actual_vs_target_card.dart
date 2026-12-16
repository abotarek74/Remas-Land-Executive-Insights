import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/branch_analytics_overview.dart';
import 'package:remas_land_executive_insights/themes/app_colors.dart';

/// Actual vs Target grouped branch bar chart rendered natively via CustomPaint.
class BranchActualVsTargetCard extends StatelessWidget {
  const BranchActualVsTargetCard({
    required this.comparisons,
    super.key,
  });

  final List<BranchTargetComparison> comparisons;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final semantic = context.semanticColors;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final isDark = context.theme.brightness == Brightness.dark;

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
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.branchActualTargetTitle,
                  style: textTheme.titleMedium?.copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: colorScheme.onSurface,
                  ),
                ),
              ),
              _LegendDot(
                color: AppColors.primaryBlue,
                label: l10n.branchActualLabel,
                textColor: colorScheme.onSurface,
              ),
              const SizedBox(width: 12),
              _LegendDot(
                color: semantic.dashboardBorder,
                label: l10n.branchTargetLabel,
                textColor: colorScheme.onSurfaceVariant,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Directionality(
            textDirection: TextDirection.ltr,
            child: SizedBox(
              height: 146,
              width: double.infinity,
              child: CustomPaint(
                painter: _ActualVsTargetPainter(
                  comparisons: comparisons,
                  actualColor: AppColors.primaryBlue,
                  underTargetColor: isDark
                      ? AppColors.darkErrorToken
                      : AppColors.danger,
                  targetColor: semantic.dashboardBorder,
                  axisColor: semantic.dashboardBorder,
                  labelColor: isDark
                      ? AppColors.darkOnSurfaceVariant
                      : AppColors.textSecondaryLight,
                  labelStyle: GoogleFonts.inter(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  const _LegendDot({
    required this.color,
    required this.label,
    required this.textColor,
  });

  final Color color;
  final String label;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 4),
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

class _ActualVsTargetPainter extends CustomPainter {
  _ActualVsTargetPainter({
    required this.comparisons,
    required this.actualColor,
    required this.underTargetColor,
    required this.targetColor,
    required this.axisColor,
    required this.labelColor,
    required this.labelStyle,
  });

  final List<BranchTargetComparison> comparisons;
  final Color actualColor;
  final Color underTargetColor;
  final Color targetColor;
  final Color axisColor;
  final Color labelColor;
  final TextStyle labelStyle;

  static const double _maxScore = 100.0;

  @override
  void paint(Canvas canvas, Size size) {
    if (comparisons.isEmpty) {
      return;
    }

    const topPad = 14.0;
    const bottomGutter = 24.0;
    final chartH = size.height - topPad - bottomGutter;
    final baseY = topPad + chartH;

    canvas.drawLine(
      Offset(8, baseY),
      Offset(size.width - 8, baseY),
      Paint()
        ..color = axisColor
        ..strokeWidth = 1,
    );

    final slotW = size.width / comparisons.length;
    const barW = 18.0;
    const pairGap = 4.0;

    for (var i = 0; i < comparisons.length; i++) {
      final item = comparisons[i];
      final centerX = slotW * (i + 0.5);
      final actualH = ((item.actualScore / _maxScore) * chartH).clamp(
        8.0,
        chartH,
      );
      final targetH = ((item.targetScore / _maxScore) * chartH).clamp(
        8.0,
        chartH,
      );

      final actualLeft = centerX - barW - pairGap / 2;
      final targetLeft = centerX + pairGap / 2;

      canvas.drawRRect(
        RRect.fromRectAndCorners(
          Rect.fromLTWH(actualLeft, baseY - actualH, barW, actualH),
          topLeft: const Radius.circular(4),
          topRight: const Radius.circular(4),
        ),
        Paint()..color = item.isUnderTarget ? underTargetColor : actualColor,
      );

      canvas.drawRRect(
        RRect.fromRectAndCorners(
          Rect.fromLTWH(targetLeft, baseY - targetH, barW, targetH),
          topLeft: const Radius.circular(4),
          topRight: const Radius.circular(4),
        ),
        Paint()..color = targetColor,
      );

      final tp = TextPainter(
        text: TextSpan(
          text: item.code,
          style: labelStyle.copyWith(color: labelColor),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(centerX - tp.width / 2, baseY + 6));
    }
  }

  @override
  bool shouldRepaint(covariant _ActualVsTargetPainter oldDelegate) =>
      oldDelegate.comparisons != comparisons ||
      oldDelegate.targetColor != targetColor;
}
