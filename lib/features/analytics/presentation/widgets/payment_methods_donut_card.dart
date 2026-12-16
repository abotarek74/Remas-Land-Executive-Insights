import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/sales_analytics_overview.dart';
import 'package:remas_land_executive_insights/themes/app_colors.dart';
import 'package:remas_land_executive_insights/themes/app_typography.dart';

/// Payment Methods & Distribution donut chart card rendered natively via CustomPaint.
class PaymentMethodsDonutCard extends StatelessWidget {
  const PaymentMethodsDonutCard({
    required this.shares,
    super.key,
  });

  final List<PaymentMethodShare> shares;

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
          'warning' => AppColors.warningOrange,
          _ => AppColors.textSecondaryLight,
        };

    String labelForId(String id) => switch (id) {
          'mada' => l10n.analyticsPmMada,
          'card' => l10n.analyticsPmCard,
          'transfer' => l10n.analyticsPmTransfer,
          'cash' => l10n.analyticsPmCash,
          _ => id,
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
            l10n.analyticsPaymentDonutTitle,
            style: textTheme.titleMedium?.copyWith(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              SizedBox(
                width: 116,
                height: 116,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    CustomPaint(
                      size: const Size(116, 116),
                      painter: _DonutChartPainter(
                        shares: shares,
                        segmentColors:
                            shares.map((s) => colorForKey(s.colorKey)).toList(),
                        trackColor: semantic.dashboardSurfaceHigh,
                      ),
                    ),
                    Text(
                      '100%',
                      style: AppTypography.kpiStyle(
                        context,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: colorScheme.onSurface,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (var i = 0; i < shares.length; i++) ...[
                      if (i > 0) const SizedBox(height: 6),
                      Row(
                        children: [
                          Container(
                            width: 10,
                            height: 10,
                            decoration: BoxDecoration(
                              color: colorForKey(shares[i].colorKey),
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              labelForId(shares[i].id),
                              style: textTheme.labelSmall?.copyWith(
                                fontWeight: FontWeight.w400,
                                color: colorScheme.onSurface,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '${shares[i].percentage}%',
                            style: AppTypography.kpiStyle(
                              context,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: colorScheme.onSurface,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DonutChartPainter extends CustomPainter {
  _DonutChartPainter({
    required this.shares,
    required this.segmentColors,
    required this.trackColor,
  });

  final List<PaymentMethodShare> shares;
  final List<Color> segmentColors;
  final Color trackColor;

  @override
  void paint(Canvas canvas, Size size) {
    const strokeWidth = 15.0;
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (math.min(size.width, size.height) - strokeWidth) / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = trackColor
        ..strokeWidth = strokeWidth
        ..style = PaintingStyle.stroke,
    );

    final total = shares.fold<int>(0, (sum, s) => sum + s.percentage);
    if (total <= 0) {
      return;
    }

    var startAngle = -math.pi / 2;
    for (var i = 0; i < shares.length; i++) {
      final sweepAngle = (shares[i].percentage / total) * (2 * math.pi);
      canvas.drawArc(
        rect,
        startAngle,
        sweepAngle,
        false,
        Paint()
          ..color = segmentColors[i]
          ..strokeWidth = strokeWidth
          ..strokeCap = StrokeCap.butt
          ..style = PaintingStyle.stroke,
      );
      startAngle += sweepAngle;
    }
  }

  @override
  bool shouldRepaint(covariant _DonutChartPainter oldDelegate) =>
      oldDelegate.shares != shares || oldDelegate.trackColor != trackColor;
}
