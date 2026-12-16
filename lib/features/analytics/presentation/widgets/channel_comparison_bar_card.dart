import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/sales_analytics_overview.dart';
import 'package:remas_land_executive_insights/themes/app_colors.dart';

/// Sales Comparison by Channel bar chart card rendered natively via CustomPaint.
class ChannelComparisonBarCard extends StatelessWidget {
  const ChannelComparisonBarCard({
    required this.bars,
    super.key,
  });

  final List<ChannelSalesItem> bars;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final semantic = context.semanticColors;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final isDark = context.theme.brightness == Brightness.dark;

    Color colorForKey(String key) => switch (key) {
          'primary' => AppColors.primaryBlue,
          'navy' => isDark ? AppColors.darkPrimaryToken : AppColors.deepNavy,
          'success' => isDark ? AppColors.darkSuccessToken : AppColors.success,
          _ => AppColors.textSecondaryLight,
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
            l10n.analyticsSalesBarTitle,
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
              height: 146,
              width: double.infinity,
              child: CustomPaint(
                painter: _ChannelBarPainter(
                  bars: bars,
                  barColors: bars.map((b) => colorForKey(b.colorKey)).toList(),
                  axisLineColor: semantic.dashboardBorder,
                  valueColor: colorScheme.onSurface,
                  labelColor: isDark
                      ? AppColors.darkOnSurfaceVariant
                      : AppColors.textSecondaryLight,
                  textStyle: GoogleFonts.inter(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w600,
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

class _ChannelBarPainter extends CustomPainter {
  _ChannelBarPainter({
    required this.bars,
    required this.barColors,
    required this.axisLineColor,
    required this.valueColor,
    required this.labelColor,
    required this.textStyle,
  });

  final List<ChannelSalesItem> bars;
  final List<Color> barColors;
  final Color axisLineColor;
  final Color valueColor;
  final Color labelColor;
  final TextStyle textStyle;

  static const double _maxVal = 2.8;

  @override
  void paint(Canvas canvas, Size size) {
    if (bars.isEmpty) {
      return;
    }

    const topPad = 20.0;
    const bottomGutter = 24.0;
    final chartH = size.height - topPad - bottomGutter;
    final baseY = topPad + chartH;

    canvas.drawLine(
      Offset(8, baseY),
      Offset(size.width - 8, baseY),
      Paint()
        ..color = axisLineColor
        ..strokeWidth = 1,
    );

    final slotWidth = size.width / bars.length;
    final barWidth = (slotWidth * 0.52).clamp(28.0, 48.0);

    for (var i = 0; i < bars.length; i++) {
      final item = bars[i];
      final centerX = slotWidth * (i + 0.5);
      final barHeight = ((item.valueMillions / _maxVal) * chartH).clamp(
        10.0,
        chartH,
      );
      final topY = baseY - barHeight;

      final rrect = RRect.fromRectAndCorners(
        Rect.fromLTWH(
          centerX - barWidth / 2,
          topY,
          barWidth,
          barHeight,
        ),
        topLeft: const Radius.circular(6),
        topRight: const Radius.circular(6),
      );
      canvas.drawRRect(rrect, Paint()..color = barColors[i]);

      final valTp = TextPainter(
        text: TextSpan(
          text: item.valueDisplay,
          style: textStyle.copyWith(color: valueColor),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      valTp.paint(canvas, Offset(centerX - valTp.width / 2, topY - 16));

      final lblTp = TextPainter(
        text: TextSpan(
          text: item.channelLabel,
          style: textStyle.copyWith(
            color: labelColor,
            fontWeight: FontWeight.w500,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      lblTp.paint(canvas, Offset(centerX - lblTp.width / 2, baseY + 6));
    }
  }

  @override
  bool shouldRepaint(covariant _ChannelBarPainter oldDelegate) =>
      oldDelegate.bars != bars || oldDelegate.valueColor != valueColor;
}
