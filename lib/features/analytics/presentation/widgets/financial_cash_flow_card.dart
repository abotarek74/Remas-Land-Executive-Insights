import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/themes/app_colors.dart';
import 'package:remas_land_executive_insights/themes/app_typography.dart';

/// Cash Flow Trends area & line chart rendered natively via CustomPaint.
class FinancialCashFlowCard extends StatelessWidget {
  const FinancialCashFlowCard({
    required this.netDisplay,
    required this.months,
    required this.values,
    super.key,
  });

  final String netDisplay;
  final List<String> months;
  final List<double> values;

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
                  l10n.financialCashFlowTitle,
                  style: textTheme.titleMedium?.copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: colorScheme.onSurface,
                  ),
                ),
              ),
              Text(
                netDisplay,
                style: AppTypography.kpiStyle(
                  context,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: semantic.success,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Directionality(
            textDirection: TextDirection.ltr,
            child: SizedBox(
              height: 132,
              width: double.infinity,
              child: CustomPaint(
                painter: _CashFlowPainter(
                  months: months,
                  values: values,
                  axisColor: semantic.dashboardBorder,
                  labelColor: isDark
                      ? AppColors.darkOnSurfaceVariant
                      : AppColors.textSecondaryLight,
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

class _CashFlowPainter extends CustomPainter {
  _CashFlowPainter({
    required this.months,
    required this.values,
    required this.axisColor,
    required this.labelColor,
    required this.axisTextStyle,
  });

  final List<String> months;
  final List<double> values;
  final Color axisColor;
  final Color labelColor;
  final TextStyle axisTextStyle;

  @override
  void paint(Canvas canvas, Size size) {
    if (months.isEmpty || values.isEmpty) {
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
    final offsets = <Offset>[
      for (var i = 0; i < values.length; i++)
        Offset(leftPad + i * stepX, baseY - values[i].clamp(0.0, 1.0) * chartH),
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
      Paint()..color = AppColors.primaryBlue.withValues(alpha: 0.10),
    );

    final linePath = Path()..moveTo(offsets.first.dx, offsets.first.dy);
    for (var i = 1; i < offsets.length; i++) {
      linePath.lineTo(offsets[i].dx, offsets[i].dy);
    }
    canvas.drawPath(
      linePath,
      Paint()
        ..color = AppColors.primaryBlue
        ..strokeWidth = 2.5
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..style = PaintingStyle.stroke,
    );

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

  @override
  bool shouldRepaint(covariant _CashFlowPainter oldDelegate) =>
      oldDelegate.months != months || oldDelegate.values != values;
}
