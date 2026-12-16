import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';

/// Semantic direction for KPI trend badges.
enum KpiTrendDirection { positive, negative, neutral }

/// Reusable theme-aware KPI card for executive metrics.
class AppKpiCard extends StatelessWidget {
  const AppKpiCard({
    required this.title,
    required this.value,
    super.key,
    this.subtitle,
    this.trendLabel,
    this.trendDirection = KpiTrendDirection.neutral,
    this.trendIcon,
    this.icon,
    this.iconBackgroundColor,
    this.iconColor,
    this.badgeBackgroundColor,
    this.badgeForegroundColor,
    this.backgroundColor,
    this.borderColor,
    this.borderRadius = 16,
    this.valueStyle,
    this.onTap,
  });

  final String title;
  final String value;
  final String? subtitle;
  final String? trendLabel;
  final KpiTrendDirection trendDirection;
  final IconData? trendIcon;
  final IconData? icon;
  final Color? iconBackgroundColor;
  final Color? iconColor;
  final Color? badgeBackgroundColor;
  final Color? badgeForegroundColor;
  final Color? backgroundColor;
  final Color? borderColor;
  final double borderRadius;
  final TextStyle? valueStyle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final semantic = context.semanticColors;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    final (Color defaultTrendColor, Color defaultTrendBg, IconData defaultIcon) =
        switch (trendDirection) {
      KpiTrendDirection.positive => (
          semantic.onSuccessSoft,
          semantic.successSoft,
          Icons.trending_up_rounded,
        ),
      KpiTrendDirection.negative => (
          semantic.onDangerSoft,
          semantic.dangerSoft,
          Icons.trending_down_rounded,
        ),
      KpiTrendDirection.neutral => (
          semantic.textSecondary,
          semantic.primarySoft,
          Icons.remove_rounded,
        ),
    };

    final effectiveBadgeBg = badgeBackgroundColor ?? defaultTrendBg;
    final effectiveBadgeFg = badgeForegroundColor ?? defaultTrendColor;
    final effectiveTrendIcon = trendIcon ?? defaultIcon;

    return Card(
      color: backgroundColor ?? colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(borderRadius),
        side: BorderSide(color: borderColor ?? semantic.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: textTheme.titleSmall?.copyWith(
                        fontSize: 15,
                        color: colorScheme.onSurfaceVariant,
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (icon != null) ...[
                    const SizedBox(width: 8),
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: iconBackgroundColor ?? semantic.primarySoft,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        icon,
                        size: 20,
                        color: iconColor ?? colorScheme.primary,
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    value,
                    style: valueStyle ??
                        textTheme.headlineMedium?.copyWith(
                          color: colorScheme.onSurface,
                        ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (trendLabel != null || subtitle != null) ...[
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        if (trendLabel != null)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: effectiveBadgeBg,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (trendDirection !=
                                        KpiTrendDirection.neutral ||
                                    trendIcon != null) ...[
                                  Icon(
                                    effectiveTrendIcon,
                                    size: 13,
                                    color: effectiveBadgeFg,
                                  ),
                                  const SizedBox(width: 3),
                                ],
                                Text(
                                  trendLabel!,
                                  style: textTheme.labelSmall?.copyWith(
                                    color: effectiveBadgeFg,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        if (subtitle != null)
                          Text(
                            subtitle!,
                            style: textTheme.bodySmall?.copyWith(
                              color: semantic.textSecondary,
                            ),
                          ),
                      ],
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
