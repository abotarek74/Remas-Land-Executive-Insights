import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/themes/app_colors.dart';

/// Category Sales Trends multi-line chart rendered natively via CustomPaint.
class ProductCategoryTrendsCard extends StatelessWidget {
  const ProductCategoryTrendsCard({
    required this.months,
    required this.residentialValues,
    required this.commercialValues,
    required this.officeValues,
    super.key,
  });

  final List<String> months;
  final List<double> residentialValues;
  final List<double> commercialValues;
  final List<double> officeValues;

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
          Text(
            l10n.productTrendTitle,
            style: textTheme.titleMedium?.copyWith(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 12),
          Directionality(
            textDirection: TextDirection.ltr,
            child: SizedBox(
              height: 140,
              width: double.infinity,
              child: CustomPaint(
                painter: _CategoryTrendsPainter(
                  months: months,
                  residentialValues: residentialValues,
                  commercialValues: commercialValues,
                  officeValues: officeValues,
                  axisColor: semantic.dashboardBorder,
                  labelColor: isDark
                      ? AppColors.darkOnSurfaceVariant
                      : AppColors.textSecondaryLight,
                  commercialColor: isDark
                      ? AppColors.darkPrimaryToken
                      : AppColors.deepNavy,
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

class _CategoryTrendsPainter extends CustomPainter {
  _CategoryTrendsPainter({
    required this.months,
    required this.residentialValues,
    required this.commercialValues,
    required this.officeValues,
    required this.axisColor,
    required this.labelColor,
    required this.commercialColor,
    required this.axisTextStyle,
  });

  final List<String> months;
  final List<double> residentialValues;
  final List<double> commercialValues;
  final List<double> officeValues;
  final Color axisColor;
  final Color labelColor;
  final Color commercialColor;
  final TextStyle axisTextStyle;

  @override
  void paint(Canvas canvas, Size size) {
    if (months.isEmpty) {
      return;
    }

    const leftPad = 18.0;
    const rightPad = 18.0;
    const topPad = 12.0;
    const bottomGutter = 24.0;

    final chartW = size.width - leftPad - rightPad;
    final chartH = size.height - topPad - bottomGutter;
    final baseY = topPad + chartH;

    canvas.drawLine(
      Offset(8, baseY),
      Offset(size.width - 8, baseY),
      Paint()
        ..color = axisColor
        ..strokeWidth = 1,
    );

    final stepX = months.length > 1 ? chartW / (months.length - 1) : 0.0;

    List<Offset> toOffsets(List<double> values) => [
          for (var i = 0; i < values.length; i++)
            Offset(leftPad + i * stepX, baseY - values[i].clamp(0.0, 1.0) * chartH),
        ];

    void drawSolid(List<Offset> pts, Color color, double stroke) {
      if (pts.isEmpty) {
        return;
      }
      final path = Path()..moveTo(pts.first.dx, pts.first.dy);
      for (var i = 1; i < pts.length; i++) {
        path.lineTo(pts[i].dx, pts[i].dy);
      }
      canvas.drawPath(
        path,
        Paint()
          ..color = color
          ..strokeWidth = stroke
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round
          ..style = PaintingStyle.stroke,
      );
    }

    drawSolid(toOffsets(residentialValues), AppColors.primaryBlue, 2.5);
    drawSolid(toOffsets(commercialValues), commercialColor, 2.0);

    final offPts = toOffsets(officeValues);
    final dashPaint = Paint()
      ..color = AppColors.warningOrange
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round;
    for (var i = 0; i < offPts.length - 1; i++) {
      _drawDashed(canvas, offPts[i], offPts[i + 1], dashPaint);
    }

    for (var i = 0; i < months.length; i++) {
      final isLast = i == months.length - 1;
      final x = leftPad + i * stepX;
      final tp = TextPainter(
        text: TextSpan(
          text: months[i],
          style: axisTextStyle.copyWith(
            color: isLast ? AppColors.primaryBlue : labelColor,
            fontWeight: isLast ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(x - tp.width / 2, baseY + 6));
    }
  }

  void _drawDashed(Canvas canvas, Offset a, Offset b, Paint paint) {
    const dash = 4.0;
    const gap = 3.0;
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
  bool shouldRepaint(covariant _CategoryTrendsPainter oldDelegate) =>
      oldDelegate.months != months ||
      oldDelegate.commercialColor != commercialColor;
}
