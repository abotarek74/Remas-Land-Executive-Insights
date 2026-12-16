import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/sales_analytics_overview.dart';
import 'package:remas_land_executive_insights/themes/app_colors.dart';
import 'package:remas_land_executive_insights/themes/app_typography.dart';

/// Cumulative Revenue Growth area chart card rendered natively via CustomPaint.
class RevenueGrowthAreaCard extends StatelessWidget {
  const RevenueGrowthAreaCard({
    required this.points,
    required this.badgeLabel,
    super.key,
  });

  final List<RevenueGrowthPoint> points;
  final String badgeLabel;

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
                  l10n.analyticsRevGrowthTitle,
                  style: textTheme.titleMedium?.copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: colorScheme.onSurface,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: semantic.successSoft,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  badgeLabel,
                  style: AppTypography.kpiStyle(
                    context,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: semantic.onSuccessSoft,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Directionality(
            textDirection: TextDirection.ltr,
            child: SizedBox(
              height: 160,
              width: double.infinity,
              child: CustomPaint(
                painter: _RevenueGrowthAreaPainter(
                  points: points,
                  gridColor: semantic.dashboardBorder,
                  labelColor: isDark
                      ? AppColors.darkOnSurfaceVariant
                      : AppColors.textSecondaryLight,
                  strokeColor: isDark
                      ? AppColors.darkSuccessToken
                      : AppColors.success,
                  axisTextStyle: GoogleFonts.inter(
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

class _RevenueGrowthAreaPainter extends CustomPainter {
  _RevenueGrowthAreaPainter({
    required this.points,
    required this.gridColor,
    required this.labelColor,
    required this.strokeColor,
    required this.axisTextStyle,
  });

  final List<RevenueGrowthPoint> points;
  final Color gridColor;
  final Color labelColor;
  final Color strokeColor;
  final TextStyle axisTextStyle;

  static const double _maxY = 5.2;

  @override
  void paint(Canvas canvas, Size size) {
    if (points.isEmpty) {
      return;
    }

    const leftGutter = 34.0;
    const rightPad = 14.0;
    const topPad = 12.0;
    const bottomGutter = 24.0;

    final chartW = size.width - leftGutter - rightPad;
    final chartH = size.height - topPad - bottomGutter;
    final baseY = topPad + chartH;

    double yFor(double v) {
      final norm = (v / _maxY).clamp(0.0, 1.0);
      return baseY - norm * chartH;
    }

    final gridPaint = Paint()
      ..color = gridColor.withValues(alpha: 0.7)
      ..strokeWidth = 1;

    for (final (tick, label) in [(5.0, '5.0M'), (2.5, '2.5M'), (0.0, '0')]) {
      final y = yFor(tick);
      if (tick > 0) {
        _drawDashed(
          canvas,
          Offset(leftGutter, y),
          Offset(size.width - rightPad, y),
          gridPaint,
        );
      } else {
        canvas.drawLine(
          Offset(leftGutter, y),
          Offset(size.width - rightPad, y),
          gridPaint,
        );
      }

      final tp = TextPainter(
        text: TextSpan(
          text: label,
          style: axisTextStyle.copyWith(color: labelColor),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(0, y - tp.height / 2));
    }

    final stepX = points.length > 1 ? chartW / (points.length - 1) : 0.0;
    final offsets = <Offset>[
      for (var i = 0; i < points.length; i++)
        Offset(leftGutter + i * stepX, yFor(points[i].valueMillions)),
    ];

    final areaPath = Path()
      ..moveTo(offsets.first.dx, baseY)
      ..lineTo(offsets.first.dx, offsets.first.dy);
    for (var i = 1; i < offsets.length; i++) {
      areaPath.lineTo(offsets[i].dx, offsets[i].dy);
    }
    areaPath
      ..lineTo(offsets.last.dx, baseY)
      ..close();
    canvas.drawPath(
      areaPath,
      Paint()..color = strokeColor.withValues(alpha: 0.16),
    );

    final linePath = Path()..moveTo(offsets.first.dx, offsets.first.dy);
    for (var i = 1; i < offsets.length; i++) {
      linePath.lineTo(offsets[i].dx, offsets[i].dy);
    }
    canvas.drawPath(
      linePath,
      Paint()
        ..color = strokeColor
        ..strokeWidth = 2.5
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..style = PaintingStyle.stroke,
    );

    for (var i = 0; i < points.length; i++) {
      final isLast = i == points.length - 1;
      final xTp = TextPainter(
        text: TextSpan(
          text: points[i].label,
          style: axisTextStyle.copyWith(
            color: isLast ? strokeColor : labelColor,
            fontWeight: isLast ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      xTp.paint(canvas, Offset(offsets[i].dx - xTp.width / 2, baseY + 6));
    }
  }

  void _drawDashed(Canvas canvas, Offset a, Offset b, Paint paint) {
    const dash = 4.0;
    const gap = 4.0;
    final vec = b - a;
    final len = vec.distance;
    if (len == 0) {
      return;
    }
    final dir = vec / len;
    var d = 0.0;
    while (d < len) {
      final next = (d + dash).clamp(0.0, len);
      canvas.drawLine(a + dir * d, a + dir * next, paint);
      d += dash + gap;
    }
  }

  @override
  bool shouldRepaint(covariant _RevenueGrowthAreaPainter oldDelegate) =>
      oldDelegate.points != points || oldDelegate.gridColor != gridColor;
}
