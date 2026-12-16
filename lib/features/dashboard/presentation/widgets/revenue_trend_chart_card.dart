import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/features/dashboard/domain/entities/executive_overview.dart';
import 'package:remas_land_executive_insights/themes/app_colors.dart';

/// Revenue Trend card with native CustomPaint line chart matching the Stitch design.
class RevenueTrendChartCard extends StatelessWidget {
  const RevenueTrendChartCard({
    required this.points,
    required this.latestLabel,
    required this.onDetailedAnalyticsTap,
    super.key,
  });

  final List<RevenueTrendPoint> points;
  final String latestLabel;
  final VoidCallback onDetailedAnalyticsTap;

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
                  l10n.revTrend,
                  style: textTheme.titleMedium?.copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: colorScheme.onSurface,
                  ),
                ),
              ),
              _LegendDot(
                color: AppColors.primaryBlue,
                label: l10n.revTrendActual,
                textColor: colorScheme.onSurface,
              ),
              const SizedBox(width: 12),
              _LegendDot(
                color: semantic.dashboardBorder,
                label: l10n.revTrendTarget,
                textColor: colorScheme.onSurfaceVariant,
              ),
            ],
          ),
          const SizedBox(height: 16),
          Directionality(
            textDirection: TextDirection.ltr,
            child: SizedBox(
              height: 204,
              width: double.infinity,
              child: CustomPaint(
                painter: _RevenueTrendPainter(
                  points: points,
                  latestLabel: latestLabel,
                  gridColor: semantic.dashboardBorder,
                  labelColor: AppColors.textSecondaryLight,
                  targetLineColor: const Color(0xFF94A3B8),
                  actualLineColor: AppColors.primaryBlue,
                  highlightDotStrokeColor: semantic.dashboardCard,
                  badgeBgColor: isDark
                      ? AppColors.primaryBlue
                      : AppColors.deepNavy,
                  axisTextStyle: GoogleFonts.inter(
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    color: AppColors.darkOnSurfaceVariant,
                  ),
                  badgeTextStyle: GoogleFonts.inter(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.white,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Divider(color: semantic.dashboardBorder, height: 1),
          const SizedBox(height: 10),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: InkWell(
              key: const Key('detailed_analytics_link'),
              onTap: onDetailedAnalyticsTap,
              borderRadius: BorderRadius.circular(8),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      l10n.detailedAnalytics,
                      style: textTheme.labelMedium?.copyWith(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: semantic.dashboardPrimaryText,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Icon(
                      Icons.arrow_forward_rounded,
                      size: 16,
                      color: semantic.dashboardPrimaryText,
                    ),
                  ],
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

class _RevenueTrendPainter extends CustomPainter {
  _RevenueTrendPainter({
    required this.points,
    required this.latestLabel,
    required this.gridColor,
    required this.labelColor,
    required this.targetLineColor,
    required this.actualLineColor,
    required this.highlightDotStrokeColor,
    required this.badgeBgColor,
    required this.axisTextStyle,
    required this.badgeTextStyle,
  });

  final List<RevenueTrendPoint> points;
  final String latestLabel;
  final Color gridColor;
  final Color labelColor;
  final Color targetLineColor;
  final Color actualLineColor;
  final Color highlightDotStrokeColor;
  final Color badgeBgColor;
  final TextStyle axisTextStyle;
  final TextStyle badgeTextStyle;

  static const double _minY = 2.0;
  static const double _maxY = 5.0;

  @override
  void paint(Canvas canvas, Size size) {
    if (points.isEmpty) {
      return;
    }

    const leftGutter = 40.0;
    const rightPadding = 14.0;
    const topPadding = 28.0;
    const bottomGutter = 28.0;

    final chartWidth = size.width - leftGutter - rightPadding;
    final chartHeight = size.height - topPadding - bottomGutter;
    final baseY = topPadding + chartHeight;

    double yForValue(double val) {
      final normalized = ((val - _minY) / (_maxY - _minY)).clamp(0.0, 1.0);
      return baseY - (normalized * chartHeight);
    }

    // Draw Y-axis labels & horizontal gridlines
    final yTicks = <double>[5.0, 4.0, 3.0, 2.0];
    final gridPaint = Paint()
      ..color = gridColor.withValues(alpha: 0.7)
      ..strokeWidth = 1;

    for (var i = 0; i < yTicks.length; i++) {
      final tick = yTicks[i];
      final y = yForValue(tick);

      if (i < yTicks.length - 1) {
        _drawDashedLine(
          canvas,
          Offset(leftGutter, y),
          Offset(size.width - rightPadding, y),
          gridPaint,
          dashLength: 4,
          gapLength: 4,
        );
      } else {
        canvas.drawLine(
          Offset(leftGutter, y),
          Offset(size.width - rightPadding, y),
          gridPaint,
        );
      }

      final tp = TextPainter(
        text: TextSpan(
          text: '${tick.toStringAsFixed(1)}M',
          style: axisTextStyle.copyWith(color: labelColor),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(0, y - tp.height / 2));
    }

    final stepX = points.length > 1 ? chartWidth / (points.length - 1) : 0.0;

    final actualOffsets = <Offset>[];
    final targetOffsets = <Offset>[];
    for (var i = 0; i < points.length; i++) {
      final x = leftGutter + (i * stepX);
      actualOffsets.add(Offset(x, yForValue(points[i].actualMillions)));
      targetOffsets.add(Offset(x, yForValue(points[i].targetMillions)));
    }

    // Area fill under actual line
    final areaPath = Path()
      ..moveTo(actualOffsets.first.dx, baseY)
      ..lineTo(actualOffsets.first.dx, actualOffsets.first.dy);
    for (var i = 1; i < actualOffsets.length; i++) {
      areaPath.lineTo(actualOffsets[i].dx, actualOffsets[i].dy);
    }
    areaPath
      ..lineTo(actualOffsets.last.dx, baseY)
      ..close();
    canvas.drawPath(
      areaPath,
      Paint()..color = actualLineColor.withValues(alpha: 0.08),
    );

    // Target dashed line
    final targetPaint = Paint()
      ..color = targetLineColor
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;
    for (var i = 0; i < targetOffsets.length - 1; i++) {
      _drawDashedLine(
        canvas,
        targetOffsets[i],
        targetOffsets[i + 1],
        targetPaint,
        dashLength: 5,
        gapLength: 4,
      );
    }

    // Actual polyline
    final actualPath = Path()
      ..moveTo(actualOffsets.first.dx, actualOffsets.first.dy);
    for (var i = 1; i < actualOffsets.length; i++) {
      actualPath.lineTo(actualOffsets[i].dx, actualOffsets[i].dy);
    }
    canvas.drawPath(
      actualPath,
      Paint()
        ..color = actualLineColor
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..style = PaintingStyle.stroke,
    );

    // Data point dots & X-axis labels
    final dotPaint = Paint()..color = actualLineColor;
    for (var i = 0; i < points.length; i++) {
      final pt = actualOffsets[i];
      final isLast = i == points.length - 1;

      if (isLast) {
        canvas.drawCircle(pt, 5.5, Paint()..color = actualLineColor);
        canvas.drawCircle(
          pt,
          5.5,
          Paint()
            ..color = highlightDotStrokeColor
            ..strokeWidth = 2
            ..style = PaintingStyle.stroke,
        );
      } else {
        canvas.drawCircle(pt, 3.5, dotPaint);
      }

      final xLabelPainter = TextPainter(
        text: TextSpan(
          text: points[i].monthLabel,
          style: axisTextStyle.copyWith(
            color: isLast ? actualLineColor : labelColor,
            fontWeight: isLast ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      xLabelPainter.paint(
        canvas,
        Offset(pt.dx - xLabelPainter.width / 2, baseY + 8),
      );
    }

    // Latest callout badge above last data point
    final lastPt = actualOffsets.last;
    const badgeWidth = 46.0;
    const badgeHeight = 20.0;
    final badgeLeft = (lastPt.dx - badgeWidth * 0.72)
        .clamp(leftGutter, size.width - badgeWidth);
    final badgeTop = (lastPt.dy - badgeHeight - 8).clamp(0.0, baseY);

    final badgeRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(badgeLeft, badgeTop, badgeWidth, badgeHeight),
      const Radius.circular(6),
    );
    canvas.drawRRect(badgeRect, Paint()..color = badgeBgColor);

    final badgeTp = TextPainter(
      text: TextSpan(text: latestLabel, style: badgeTextStyle),
      textDirection: TextDirection.ltr,
    )..layout();
    badgeTp.paint(
      canvas,
      Offset(
        badgeLeft + (badgeWidth - badgeTp.width) / 2,
        badgeTop + (badgeHeight - badgeTp.height) / 2,
      ),
    );
  }

  void _drawDashedLine(
    Canvas canvas,
    Offset start,
    Offset end,
    Paint paint, {
    required double dashLength,
    required double gapLength,
  }) {
    final totalVector = end - start;
    final distance = totalVector.distance;
    if (distance == 0) {
      return;
    }
    final unit = totalVector / distance;
    var current = 0.0;
    while (current < distance) {
      final next = (current + dashLength).clamp(0.0, distance);
      canvas.drawLine(start + unit * current, start + unit * next, paint);
      current += dashLength + gapLength;
    }
  }

  @override
  bool shouldRepaint(covariant _RevenueTrendPainter oldDelegate) {
    return oldDelegate.points != points ||
        oldDelegate.latestLabel != latestLabel ||
        oldDelegate.gridColor != gridColor ||
        oldDelegate.badgeBgColor != badgeBgColor;
  }
}
