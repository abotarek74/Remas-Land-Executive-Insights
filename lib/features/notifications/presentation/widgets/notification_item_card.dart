import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/localization/generated/app_localizations.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/themes/app_colors.dart';
import 'package:remas_land_executive_insights/themes/app_typography.dart';

import '../../domain/entities/executive_notification.dart';

/// Card displaying a single executive notification with unread indicator,
/// priority/category badge, timestamp, and optional report navigation link.
class NotificationItemCard extends StatelessWidget {
  const NotificationItemCard({
    required this.notification,
    required this.onTap,
    super.key,
    this.onViewReport,
  });

  final ExecutiveNotification notification;
  final VoidCallback onTap;
  final VoidCallback? onViewReport;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final semantic = context.semanticColors;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final content = _resolveContent(l10n, notification.id);
    final badgeStyle = _resolveBadgeStyle(context, notification, l10n);
    final iconStyle = _resolveIconStyle(context, notification);

    final cardColor = notification.isUnread
        ? (isDark
            ? AppColors.darkSurfaceContainerHigh
            : semantic.dashboardSurfaceLow)
        : semantic.dashboardCard;

    final borderColor = notification.isUnread
        ? colorScheme.primary.withValues(alpha: isDark ? 0.45 : 0.30)
        : semantic.dashboardBorder;

    return Material(
      color: cardColor,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        key: Key('notification_card_${notification.id}'),
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: borderColor),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 44,
                height: 44,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: iconStyle.background,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  iconStyle.icon,
                  size: 22,
                  color: iconStyle.foreground,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            content.title,
                            style: textTheme.titleSmall?.copyWith(
                              fontWeight: notification.isUnread
                                  ? FontWeight.w700
                                  : FontWeight.w600,
                              color: colorScheme.onSurface,
                            ),
                          ),
                        ),
                        if (notification.isUnread) ...[
                          const SizedBox(width: 8),
                          Container(
                            key: Key('notif_unread_dot_${notification.id}'),
                            width: 8,
                            height: 8,
                            margin: const EdgeInsets.only(top: 6),
                            decoration: BoxDecoration(
                              color: colorScheme.primary,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      content.description,
                      style: textTheme.bodySmall?.copyWith(
                        color: semantic.textSecondary,
                        height: 1.45,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: badgeStyle.background,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            badgeStyle.label,
                            style: textTheme.labelSmall?.copyWith(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w700,
                              color: badgeStyle.foreground,
                            ),
                          ),
                        ),
                        Text(
                          content.time,
                          style: AppTypography.kpiStyle(
                            context,
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                            color: semantic.textSecondary,
                          ),
                        ),
                      ],
                    ),
                    if (notification.hasReportLink && onViewReport != null) ...[
                      const SizedBox(height: 10),
                      InkWell(
                        key: Key('notif_view_report_${notification.id}'),
                        onTap: onViewReport,
                        borderRadius: BorderRadius.circular(8),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: semantic.primarySoft,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.analytics_outlined,
                                size: 15,
                                color: colorScheme.primary,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                l10n.notifViewReport,
                                style: textTheme.labelSmall?.copyWith(
                                  color: colorScheme.primary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(width: 4),
                              Icon(
                                Icons.arrow_forward_rounded,
                                size: 14,
                                color: colorScheme.primary,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  _NotificationStrings _resolveContent(AppLocalizations l10n, String id) {
    return switch (id) {
      'notif1' => _NotificationStrings(
          title: l10n.notif1Title,
          description: l10n.notif1Desc,
          time: l10n.notif1Time,
        ),
      'notif2' => _NotificationStrings(
          title: l10n.notif2Title,
          description: l10n.notif2Desc,
          time: l10n.notif2Time,
        ),
      'notif3' => _NotificationStrings(
          title: l10n.notif3Title,
          description: l10n.notif3Desc,
          time: l10n.notif3Time,
        ),
      'notif4' => _NotificationStrings(
          title: l10n.notif4Title,
          description: l10n.notif4Desc,
          time: l10n.notif4Time,
        ),
      'notif5' => _NotificationStrings(
          title: l10n.notif5Title,
          description: l10n.notif5Desc,
          time: l10n.notif5Time,
        ),
      _ => _NotificationStrings(
          title: l10n.notif6Title,
          description: l10n.notif6Desc,
          time: l10n.notif6Time,
        ),
    };
  }

  _BadgeStyle _resolveBadgeStyle(
    BuildContext context,
    ExecutiveNotification item,
    AppLocalizations l10n,
  ) {
    final semantic = context.semanticColors;
    final colorScheme = context.colorScheme;

    return switch (item.badgeTone) {
      NotificationBadgeTone.highPriority => _BadgeStyle(
          label: l10n.notifPrioHigh,
          background: semantic.successSoft,
          foreground: semantic.success,
        ),
      NotificationBadgeTone.alert => _BadgeStyle(
          label: l10n.notifPrioAlert,
          background: semantic.dangerSoft,
          foreground: semantic.danger,
        ),
      NotificationBadgeTone.category => _BadgeStyle(
          label: switch (item.category) {
            NotificationCategory.financial => l10n.notifCatFinancial,
            NotificationCategory.sales => l10n.notifCatSales,
            NotificationCategory.branches => l10n.notifCatBranches,
            _ => l10n.notifCatSystem,
          },
          background: semantic.primarySoft,
          foreground: colorScheme.primary,
        ),
      NotificationBadgeTone.system => _BadgeStyle(
          label: l10n.notifCatSystem,
          background: semantic.dashboardSurfaceHigh,
          foreground: semantic.textSecondary,
        ),
    };
  }

  _IconStyle _resolveIconStyle(
    BuildContext context,
    ExecutiveNotification item,
  ) {
    final semantic = context.semanticColors;
    final colorScheme = context.colorScheme;

    return switch (item.id) {
      'notif1' => _IconStyle(
          icon: Icons.trending_up_rounded,
          background: semantic.successSoft,
          foreground: semantic.success,
        ),
      'notif2' => _IconStyle(
          icon: Icons.account_balance_wallet_outlined,
          background: semantic.primarySoft,
          foreground: colorScheme.primary,
        ),
      'notif3' => _IconStyle(
          icon: Icons.warning_amber_rounded,
          background: semantic.dangerSoft,
          foreground: semantic.danger,
        ),
      'notif4' => _IconStyle(
          icon: Icons.description_outlined,
          background: semantic.primarySoft,
          foreground: colorScheme.primary,
        ),
      'notif5' => _IconStyle(
          icon: Icons.shopping_bag_outlined,
          background: semantic.successSoft,
          foreground: semantic.success,
        ),
      _ => _IconStyle(
          icon: Icons.sync_rounded,
          background: semantic.dashboardSurfaceHigh,
          foreground: semantic.textSecondary,
        ),
    };
  }
}

class _NotificationStrings {
  const _NotificationStrings({
    required this.title,
    required this.description,
    required this.time,
  });

  final String title;
  final String description;
  final String time;
}

class _BadgeStyle {
  const _BadgeStyle({
    required this.label,
    required this.background,
    required this.foreground,
  });

  final String label;
  final Color background;
  final Color foreground;
}

class _IconStyle {
  const _IconStyle({
    required this.icon,
    required this.background,
    required this.foreground,
  });

  final IconData icon;
  final Color background;
  final Color foreground;
}
