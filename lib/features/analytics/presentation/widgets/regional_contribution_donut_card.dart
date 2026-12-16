import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/branch_analytics_overview.dart';
import 'package:remas_land_executive_insights/themes/app_colors.dart';
import 'package:remas_land_executive_insights/themes/app_typography.dart';

/// Regional Revenue Contribution donut chart card rendered natively via CustomPaint.
class RegionalContributionDonutCard extends StatelessWidget {
  const RegionalContributionDonutCard({
    required this.totalDisplay,
    required this.slices,
    super.key,
  });

  final String totalDisplay;
  final List<RegionalContributionSlice> slices;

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
          _ => AppColors.primaryBlue,
        };

    String labelForId(String id) => switch (id) {
          'central' => l10n.regionCentral,
          'west' => l10n.regionWestern,
          'east' => l10n.regionEastern,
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
            l10n.branchContribTitle,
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
                width: 112,
                height: 112,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    CustomPaint(
                      size: const Size(112, 112),
                      painter: _RegionalDonutPainter(
                        slices: slices,
                        colors:
                            slices.map((s) => colorForKey(s.colorKey)).toList(),
                      ),
                    ),
                    Text(
                      totalDisplay,
                      style: AppTypography.kpiStyle(
                        context,
                        fontSize: 12,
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
                    for (var i = 0; i < slices.length; i++) ...[
                      if (i > 0) const SizedBox(height: 6),
                      Row(
                        children: [
                          Container(
                            width: 10,
                            height: 10,
                            decoration: BoxDecoration(
                              color: colorForKey(slices[i].colorKey),
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              labelForId(slices[i].id),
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
                            '${slices[i].percentage}%',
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

class _RegionalDonutPainter extends CustomPainter {
  _RegionalDonutPainter({
    required this.slices,
    required this.colors,
  });

  final List<RegionalContributionSlice> slices;
  final List<Color> colors;

  @override
  void paint(Canvas canvas, Size size) {
    const strokeWidth = 15.0;
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (math.min(size.width, size.height) - strokeWidth) / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    final total = slices.fold<int>(0, (sum, s) => sum + s.percentage);
    if (total <= 0) {
      return;
    }

    var startAngle = -math.pi / 2;
    for (var i = 0; i < slices.length; i++) {
      final sweep = (slices[i].percentage / total) * (2 * math.pi);
      canvas.drawArc(
        rect,
        startAngle,
        sweep,
        false,
        Paint()
          ..color = colors[i]
          ..strokeWidth = strokeWidth
          ..strokeCap = StrokeCap.butt
          ..style = PaintingStyle.stroke,
      );
      startAngle += sweep;
    }
  }

  @override
  bool shouldRepaint(covariant _RegionalDonutPainter oldDelegate) =>
      oldDelegate.slices != slices;
}
