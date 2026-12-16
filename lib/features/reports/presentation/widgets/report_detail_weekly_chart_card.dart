import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/features/reports/domain/entities/report_detail.dart';
import 'package:remas_land_executive_insights/themes/app_colors.dart';
import 'package:remas_land_executive_insights/themes/app_typography.dart';

/// Weekly Revenue: Actual vs Target bar chart card inside Report Details.
class ReportDetailWeeklyChartCard extends StatelessWidget {
  const ReportDetailWeeklyChartCard({
    required this.bars,
    super.key,
  });

  final List<ReportWeeklyBarPoint> bars;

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
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  l10n.reportWeeklyChartTitle,
                  style: textTheme.titleSmall?.copyWith(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: colorScheme.onSurface,
                  ),
                ),
              ),
              Text(
                'EGP',
                style: AppTypography.kpiStyle(
                  context,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              _LegendDot(
                color: AppColors.primaryBlue,
                label: l10n.branchActualLabel,
                textColor: colorScheme.onSurfaceVariant,
              ),
              const SizedBox(width: 16),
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
              height: 148,
              width: double.infinity,
              child: CustomPaint(
                painter: _ReportWeeklyBarPainter(
                  bars: bars,
                  axisColor: semantic.dashboardBorder,
                  targetColor: semantic.dashboardBorder,
                  labelColor: isDark
                      ? AppColors.darkOnSurfaceVariant
                      : AppColors.textSecondaryLight,
                  labelStyle: GoogleFonts.inter(
                    fontSize: 11,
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

class _ReportWeeklyBarPainter extends CustomPainter {
  _ReportWeeklyBarPainter({
    required this.bars,
    required this.axisColor,
    required this.targetColor,
    required this.labelColor,
    required this.labelStyle,
  });

  final List<ReportWeeklyBarPoint> bars;
  final Color axisColor;
  final Color targetColor;
  final Color labelColor;
  final TextStyle labelStyle;

  static const double _maxScore = 112.0;

  @override
  void paint(Canvas canvas, Size size) {
    if (bars.isEmpty) {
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

    final slotW = size.width / bars.length;
    const barW = 18.0;
    const pairGap = 4.0;

    for (var i = 0; i < bars.length; i++) {
      final item = bars[i];
      final centerX = slotW * (i + 0.5);
      final targetH = ((item.targetScore / _maxScore) * chartH).clamp(
        8.0,
        chartH,
      );
      final actualH = ((item.actualScore / _maxScore) * chartH).clamp(
        8.0,
        chartH,
      );

      canvas.drawRRect(
        RRect.fromRectAndCorners(
          Rect.fromLTWH(
            centerX - barW - pairGap / 2,
            baseY - targetH,
            barW,
            targetH,
          ),
          topLeft: const Radius.circular(4),
          topRight: const Radius.circular(4),
        ),
        Paint()..color = targetColor,
      );

      canvas.drawRRect(
        RRect.fromRectAndCorners(
          Rect.fromLTWH(centerX + pairGap / 2, baseY - actualH, barW, actualH),
          topLeft: const Radius.circular(4),
          topRight: const Radius.circular(4),
        ),
        Paint()
          ..color = item.isExceedingHighlight
              ? AppColors.success
              : AppColors.primaryBlue,
      );

      final tp = TextPainter(
        text: TextSpan(
          text: item.weekLabel,
          style: labelStyle.copyWith(color: labelColor),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(centerX - tp.width / 2, baseY + 6));
    }
  }

  @override
  bool shouldRepaint(covariant _ReportWeeklyBarPainter oldDelegate) =>
      oldDelegate.bars != bars || oldDelegate.targetColor != targetColor;
}
