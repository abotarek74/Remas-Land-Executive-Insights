import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/localization/locale_controller.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/routing/route_names.dart';
import 'package:remas_land_executive_insights/themes/app_colors.dart';
import 'package:remas_land_executive_insights/themes/app_typography.dart';

import '../../domain/entities/executive_notification.dart';
import '../controllers/notifications_controller.dart';
import '../widgets/notification_item_card.dart';
import '../widgets/notifications_empty_state.dart';

/// Notifications Center screen converted from the official Stitch HTML design.
class NotificationsCenterPage extends StatefulWidget {
  const NotificationsCenterPage({
    required this.localeController,
    super.key,
    this.controller,
  });

  final LocaleController localeController;
  final NotificationsController? controller;

  @override
  State<NotificationsCenterPage> createState() =>
      _NotificationsCenterPageState();
}

class _NotificationsCenterPageState extends State<NotificationsCenterPage> {
  late final NotificationsController _controller;
  late final bool _ownsController;

  @override
  void initState() {
    super.initState();
    _ownsController = widget.controller == null;
    _controller = widget.controller ?? NotificationsController();
  }

  @override
  void dispose() {
    if (_ownsController) {
      _controller.dispose();
    }
    super.dispose();
  }

  void _handleBack() {
    final navigator = Navigator.of(context);
    if (navigator.canPop()) {
      navigator.pop();
    } else {
      navigator.pushReplacementNamed(RouteNames.dashboard);
    }
  }

  void _openPreferences() {
    Navigator.of(context).pushNamed(RouteNames.profile);
  }

  void _openReportDetails(ExecutiveNotification item) {
    _controller.markAsRead(item.id);
    Navigator.of(context).pushNamed(RouteNames.reportDetails);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final semantic = context.semanticColors;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: semantic.dashboardBackground,
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 448),
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              final items = _controller.filteredNotifications;
              final unreadCount = _controller.unreadCount;

              return Column(
                children: [
                  Material(
                    color: semantic.dashboardBackground,
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(color: semantic.dashboardBorder),
                        ),
                      ),
                      child: SafeArea(
                        bottom: false,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          child: Row(
                            children: [
                              InkWell(
                                key: const Key('notifications_back_btn'),
                                onTap: _handleBack,
                                borderRadius: BorderRadius.circular(999),
                                child: Container(
                                  width: 40,
                                  height: 40,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: semantic.dashboardCard,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: semantic.dashboardBorder,
                                    ),
                                  ),
                                  child: Icon(
                                    Icons.arrow_back_rounded,
                                    size: 20,
                                    color: colorScheme.onSurface,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Row(
                                  children: [
                                    Flexible(
                                      child: Text(
                                        l10n.notifPageTitle,
                                        style: textTheme.titleMedium?.copyWith(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w700,
                                          color: colorScheme.onSurface,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    if (unreadCount > 0) ...[
                                      const SizedBox(width: 8),
                                      Container(
                                        key: const Key('notif_unread_badge'),
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 2,
                                        ),
                                        decoration: BoxDecoration(
                                          color: semantic.primarySoft,
                                          borderRadius:
                                              BorderRadius.circular(999),
                                        ),
                                        child: Text(
                                          '$unreadCount',
                                          style: AppTypography.kpiStyle(
                                            context,
                                            fontSize: 11.5,
                                            fontWeight: FontWeight.w700,
                                            color: colorScheme.primary,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                              const SizedBox(width: 8),
                              InkWell(
                                key: const Key('notifications_lang_toggle'),
                                onTap: widget.localeController.toggleLocale,
                                borderRadius: BorderRadius.circular(999),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: semantic.dashboardCard,
                                    borderRadius: BorderRadius.circular(999),
                                    border: Border.all(
                                      color: semantic.dashboardBorder,
                                    ),
                                  ),
                                  child: Text(
                                    l10n.reportsLangToggle,
                                    style: textTheme.labelSmall?.copyWith(
                                      fontWeight: FontWeight.w700,
                                      color: colorScheme.primary,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              InkWell(
                                key:
                                    const Key('notifications_prefs_header_btn'),
                                onTap: _openPreferences,
                                borderRadius: BorderRadius.circular(999),
                                child: Container(
                                  width: 40,
                                  height: 40,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: semantic.dashboardCard,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: semantic.dashboardBorder,
                                    ),
                                  ),
                                  child: Icon(
                                    Icons.tune_rounded,
                                    size: 20,
                                    color: colorScheme.onSurface,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: RefreshIndicator(
                      onRefresh: () async =>
                          Future<void>.delayed(const Duration(milliseconds: 350)),
                      child: SingleChildScrollView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // Quick controls row
                          Wrap(
                            alignment: WrapAlignment.spaceBetween,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            spacing: 12,
                            runSpacing: 8,
                            children: [
                              InkWell(
                                key: const Key('notifications_mark_all_btn'),
                                onTap: unreadCount > 0
                                    ? _controller.markAllAsRead
                                    : null,
                                borderRadius: BorderRadius.circular(8),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 4,
                                    vertical: 4,
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.done_all_rounded,
                                        size: 16,
                                        color: unreadCount > 0
                                            ? colorScheme.primary
                                            : semantic.textSecondary,
                                      ),
                                      const SizedBox(width: 6),
                                      Text(
                                        l10n.notifMarkAllRead,
                                        style: textTheme.labelMedium?.copyWith(
                                          fontWeight: FontWeight.w700,
                                          color: unreadCount > 0
                                              ? colorScheme.primary
                                              : semantic.textSecondary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              InkWell(
                                key: const Key('notifications_prefs_link'),
                                onTap: _openPreferences,
                                borderRadius: BorderRadius.circular(8),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 4,
                                    vertical: 4,
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.settings_outlined,
                                        size: 15,
                                        color: semantic.textSecondary,
                                      ),
                                      const SizedBox(width: 5),
                                      Text(
                                        l10n.notifPrefsLink,
                                        style: textTheme.labelMedium?.copyWith(
                                          color: semantic.textSecondary,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          // Horizontal category filter strip
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: NotificationCategory.values
                                  .map((category) {
                                final isSelected =
                                    _controller.selectedCategory == category;
                                final activeBg = isDark
                                    ? AppColors.darkPrimaryToken
                                    : AppColors.primaryBlue;
                                final activeFg = isDark
                                    ? AppColors.darkBackground
                                    : AppColors.white;

                                return Padding(
                                  padding: const EdgeInsetsDirectional.only(
                                    end: 8,
                                  ),
                                  child: InkWell(
                                    key: Key('notif_filter_${category.name}'),
                                    onTap: () =>
                                        _controller.selectCategory(category),
                                    borderRadius: BorderRadius.circular(999),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 14,
                                        vertical: 8,
                                      ),
                                      decoration: BoxDecoration(
                                        color: isSelected
                                            ? activeBg
                                            : semantic.dashboardCard,
                                        borderRadius:
                                            BorderRadius.circular(999),
                                        border: Border.all(
                                          color: isSelected
                                              ? activeBg
                                              : semantic.dashboardBorder,
                                        ),
                                      ),
                                      child: Text(
                                        _categoryLabel(context, category),
                                        style: textTheme.labelMedium?.copyWith(
                                          fontWeight: FontWeight.w700,
                                          color: isSelected
                                              ? activeFg
                                              : colorScheme.onSurface,
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                          const SizedBox(height: 16),
                          if (items.isEmpty)
                            const NotificationsEmptyState()
                          else
                            Column(
                              children: [
                                for (var i = 0; i < items.length; i++) ...[
                                  NotificationItemCard(
                                    notification: items[i],
                                    onTap: () =>
                                        _controller.markAsRead(items[i].id),
                                    onViewReport: items[i].hasReportLink
                                        ? () => _openReportDetails(items[i])
                                        : null,
                                  ),
                                  if (i < items.length - 1)
                                    const SizedBox(height: 12),
                                ],
                              ],
                            ),
                        ],
                      ),
                    ),
                  ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  String _categoryLabel(
    BuildContext context,
    NotificationCategory category,
  ) {
    final l10n = context.l10n;
    return switch (category) {
      NotificationCategory.all => l10n.notifCatAll,
      NotificationCategory.important => l10n.notifCatImportant,
      NotificationCategory.financial => l10n.notifCatFinancial,
      NotificationCategory.sales => l10n.notifCatSales,
      NotificationCategory.branches => l10n.notifCatBranches,
      NotificationCategory.system => l10n.notifCatSystem,
    };
  }
}
