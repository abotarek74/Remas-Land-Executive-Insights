import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/financial_analytics_overview.dart';
import 'package:remas_land_executive_insights/themes/app_colors.dart';

/// Financial Breakdown Waterfall chart rendered natively via CustomPaint.
class FinancialWaterfallCard extends StatelessWidget {
  const FinancialWaterfallCard({
    required this.steps,
    super.key,
  });

  final List<FinancialWaterfallStep> steps;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final semantic = context.semanticColors;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final isDark = context.theme.brightness == Brightness.dark;

    Color colorForKey(String key) => switch (key) {
          'primary' => AppColors.primaryBlue,
          'danger' => isDark ? AppColors.darkErrorToken : AppColors.danger,
          'navy' => isDark ? AppColors.darkPrimaryToken : AppColors.deepNavy,
          'warning' => AppColors.warningOrange,
          'success' => isDark ? AppColors.darkSuccessToken : AppColors.success,
          _ => AppColors.primaryBlue,
        };

    Color valueTextColorForKey(String key) => switch (key) {
          'danger' => isDark ? AppColors.darkErrorToken : AppColors.danger,
          'warning' => AppColors.warningOrange,
          'success' => isDark ? AppColors.darkSuccessToken : AppColors.success,
          _ => colorScheme.onSurface,
        };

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
            l10n.financialWaterfallTitle,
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
              height: 158,
              width: double.infinity,
              child: CustomPaint(
                painter: _WaterfallPainter(
                  steps: steps,
                  barColors: steps.map((s) => colorForKey(s.colorKey)).toList(),
                  valueColors: steps
                      .map((s) => valueTextColorForKey(s.colorKey))
                      .toList(),
                  axisColor: semantic.dashboardBorder,
                  axisLabelColor: isDark
                      ? AppColors.darkOnSurfaceVariant
                      : AppColors.textSecondaryLight,
                  textStyle: GoogleFonts.inter(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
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

class _WaterfallPainter extends CustomPainter {
  _WaterfallPainter({
    required this.steps,
    required this.barColors,
    required this.valueColors,
    required this.axisColor,
    required this.axisLabelColor,
    required this.textStyle,
  });

  final List<FinancialWaterfallStep> steps;
  final List<Color> barColors;
  final List<Color> valueColors;
  final Color axisColor;
  final Color axisLabelColor;
  final TextStyle textStyle;

  @override
  void paint(Canvas canvas, Size size) {
    if (steps.isEmpty) {
      return;
    }

    const topPad = 22.0;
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

    final slotW = size.width / steps.length;
    final barW = (slotW * 0.68).clamp(32.0, 48.0);

    for (var i = 0; i < steps.length; i++) {
      final step = steps[i];
      final centerX = slotW * (i + 0.5);
      final topY = baseY - (step.endRatio.clamp(0.0, 1.0) * chartH);
      final bottomY = baseY - (step.startRatio.clamp(0.0, 1.0) * chartH);
      final rectH = (bottomY - topY).clamp(8.0, chartH);

      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(centerX - barW / 2, topY, barW, rectH),
          const Radius.circular(5),
        ),
        Paint()..color = barColors[i],
      );

      final valTp = TextPainter(
        text: TextSpan(
          text: step.valueDisplay,
          style: textStyle.copyWith(color: valueColors[i]),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      valTp.paint(canvas, Offset(centerX - valTp.width / 2, topY - 15));

      final lblTp = TextPainter(
        text: TextSpan(
          text: step.label,
          style: textStyle.copyWith(
            color: step.isHighlightedLabel
                ? barColors[i]
                : axisLabelColor,
            fontWeight:
                step.isHighlightedLabel ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      lblTp.paint(canvas, Offset(centerX - lblTp.width / 2, baseY + 6));
    }
  }

  @override
  bool shouldRepaint(covariant _WaterfallPainter oldDelegate) =>
      oldDelegate.steps != steps || oldDelegate.axisColor != axisColor;
}
