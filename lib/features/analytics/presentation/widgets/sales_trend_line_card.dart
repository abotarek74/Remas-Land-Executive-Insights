import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/sales_analytics_overview.dart';
import 'package:remas_land_executive_insights/themes/app_colors.dart';

/// Weekly Sales Trends Over Time line chart card rendered natively via CustomPaint.
class SalesTrendLineCard extends StatelessWidget {
  const SalesTrendLineCard({
    required this.points,
    super.key,
  });

  final List<SalesTrendPoint> points;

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
                  l10n.analyticsSalesTrendTitle,
                  style: textTheme.titleMedium?.copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: colorScheme.onSurface,
                  ),
                ),
              ),
              Text(
                l10n.analyticsWeekly,
                style: textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: semantic.dashboardPrimaryText,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Directionality(
            textDirection: TextDirection.ltr,
            child: SizedBox(
              height: 176,
              width: double.infinity,
              child: CustomPaint(
                painter: _SalesTrendLinePainter(
                  points: points,
                  gridColor: semantic.dashboardBorder,
                  labelColor: isDark
                      ? AppColors.darkOnSurfaceVariant
                      : AppColors.textSecondaryLight,
                  lineColor: AppColors.primaryBlue,
                  highlightRingColor: semantic.dashboardCard,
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

class _SalesTrendLinePainter extends CustomPainter {
  _SalesTrendLinePainter({
    required this.points,
    required this.gridColor,
    required this.labelColor,
    required this.lineColor,
    required this.highlightRingColor,
    required this.axisTextStyle,
  });

  final List<SalesTrendPoint> points;
  final Color gridColor;
  final Color labelColor;
  final Color lineColor;
  final Color highlightRingColor;
  final TextStyle axisTextStyle;

  static const double _minY = 0.25;
  static const double _maxY = 1.45;

  @override
  void paint(Canvas canvas, Size size) {
    if (points.isEmpty) {
      return;
    }
    const leftGutter = 36.0;
    const rightPad = 14.0;
    const topPad = 12.0;
    const bottomGutter = 26.0;

    final chartW = size.width - leftGutter - rightPad;
    final chartH = size.height - topPad - bottomGutter;
    final baseY = topPad + chartH;

    double yFor(double v) {
      final norm = ((v - _minY) / (_maxY - _minY)).clamp(0.0, 1.0);
      return baseY - norm * chartH;
    }

    final gridPaint = Paint()
      ..color = gridColor.withValues(alpha: 0.7)
      ..strokeWidth = 1;

    final yTicks = <double>[1.4, 1.0, 0.6];
    for (final tick in yTicks) {
      final y = yFor(tick);
      _drawDashed(canvas, Offset(leftGutter, y), Offset(size.width - rightPad, y), gridPaint);
      final tp = TextPainter(
        text: TextSpan(
          text: '${tick.toStringAsFixed(1)}M',
          style: axisTextStyle.copyWith(color: labelColor),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(0, y - tp.height / 2));
    }

    canvas.drawLine(
      Offset(leftGutter, baseY),
      Offset(size.width - rightPad, baseY),
      gridPaint,
    );

    final stepX = points.length > 1 ? chartW / (points.length - 1) : 0.0;
    final offsets = <Offset>[
      for (var i = 0; i < points.length; i++)
        Offset(leftGutter + i * stepX, yFor(points[i].valueMillions)),
    ];

    final path = Path()..moveTo(offsets.first.dx, offsets.first.dy);
    for (var i = 1; i < offsets.length; i++) {
      path.lineTo(offsets[i].dx, offsets[i].dy);
    }
    canvas.drawPath(
      path,
      Paint()
        ..color = lineColor
        ..strokeWidth = 2.75
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..style = PaintingStyle.stroke,
    );

    for (var i = 0; i < points.length; i++) {
      final pt = offsets[i];
      final isLast = i == points.length - 1;
      if (isLast) {
        canvas.drawCircle(pt, 4.5, Paint()..color = lineColor);
        canvas.drawCircle(
          pt,
          4.5,
          Paint()
            ..color = highlightRingColor
            ..strokeWidth = 1.5
            ..style = PaintingStyle.stroke,
        );
      } else {
        canvas.drawCircle(pt, 3.5, Paint()..color = lineColor);
      }

      final xTp = TextPainter(
        text: TextSpan(
          text: points[i].label,
          style: axisTextStyle.copyWith(
            color: isLast ? lineColor : labelColor,
            fontWeight: isLast ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      xTp.paint(canvas, Offset(pt.dx - xTp.width / 2, baseY + 6));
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
  bool shouldRepaint(covariant _SalesTrendLinePainter oldDelegate) =>
      oldDelegate.points != points || oldDelegate.gridColor != gridColor;
}
