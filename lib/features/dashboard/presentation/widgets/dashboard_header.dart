import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/themes/app_colors.dart';
import 'package:remas_land_executive_insights/themes/app_typography.dart';

/// Sticky executive dashboard header matching the Stitch design shell.
class DashboardHeader extends StatelessWidget {
  const DashboardHeader({
    required this.onToggleLanguage,
    required this.onNotificationsPressed,
    super.key,
    this.avatarImagePath,
    this.initials,
    this.displayName,
    this.roleTitle,
  });

  final VoidCallback onToggleLanguage;
  final VoidCallback onNotificationsPressed;
  final String? avatarImagePath;
  final String? initials;
  final String? displayName;
  final String? roleTitle;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final semantic = context.semanticColors;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final isDark = context.theme.brightness == Brightness.dark;

    return Material(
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
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.primaryBlue : AppColors.deepNavy,
                    shape: BoxShape.circle,
                  ),
                  child: avatarImagePath != null &&
                          (kIsWeb || File(avatarImagePath!).existsSync())
                      ? ClipOval(
                          child: kIsWeb
                              ? Image.network(
                                  avatarImagePath!,
                                  width: 40,
                                  height: 40,
                                  fit: BoxFit.cover,
                                )
                              : Image.file(
                                  File(avatarImagePath!),
                                  width: 40,
                                  height: 40,
                                  fit: BoxFit.cover,
                                ),
                        )
                      : Text(
                          initials ?? l10n.dashboardUserInitials,
                          style: AppTypography.kpiStyle(
                            context,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: AppColors.white,
                          ),
                        ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        l10n.dashboardGreeting,
                        style: textTheme.labelSmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Wrap(
                        spacing: 6,
                        runSpacing: 4,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(
                            displayName ?? l10n.dashboardUserName,
                            style: textTheme.titleSmall?.copyWith(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: colorScheme.onSurface,
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: semantic.secondaryContainer,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              roleTitle ?? l10n.dashboardRoleLabel,
                              style: textTheme.labelSmall?.copyWith(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w600,
                                color: semantic.onSecondaryContainer,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                InkWell(
                  key: const Key('dashboard_lang_toggle_btn'),
                  onTap: onToggleLanguage,
                  borderRadius: BorderRadius.circular(999),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: semantic.dashboardCard,
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(color: semantic.dashboardBorder),
                    ),
                    child: Text(
                      l10n.dashboardLangToggle,
                      style: textTheme.labelSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: colorScheme.onSurface,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                InkWell(
                  key: const Key('dashboard_notifications_btn'),
                  onTap: onNotificationsPressed,
                  borderRadius: BorderRadius.circular(999),
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: semantic.dashboardCard,
                          shape: BoxShape.circle,
                          border: Border.all(color: semantic.dashboardBorder),
                        ),
                        child: Icon(
                          Icons.notifications_outlined,
                          size: 20,
                          color: colorScheme.onSurface,
                        ),
                      ),
                      PositionedDirectional(
                        top: 8,
                        end: 10,
                        child: Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: AppColors.danger,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
