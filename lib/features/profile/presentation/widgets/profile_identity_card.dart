import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/themes/app_colors.dart';
import 'package:remas_land_executive_insights/themes/app_typography.dart';

/// Executive identity card displaying avatar, name, role badge, and email.
class ProfileIdentityCard extends StatelessWidget {
  const ProfileIdentityCard({
    required this.initials,
    required this.email,
    super.key,
    this.displayName,
    this.roleTitle,
    this.avatarColorIndex = 0,
    this.avatarImagePath,
    this.onEditPressed,
  });

  final String initials;
  final String email;
  final String? displayName;
  final String? roleTitle;
  final int avatarColorIndex;
  final String? avatarImagePath;
  final VoidCallback? onEditPressed;

  static const List<Color> avatarPalette = [
    AppColors.deepNavy,
    AppColors.primaryBlue,
    AppColors.success,
    AppColors.warningOrange,
    AppColors.danger,
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final semantic = context.semanticColors;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final isDark = context.theme.brightness == Brightness.dark;

    final resolvedAvatarColor = avatarColorIndex == 0 && isDark
        ? AppColors.primaryBlue
        : avatarPalette[avatarColorIndex % avatarPalette.length];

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
      child: Row(
        children: [
          InkWell(
            key: const Key('profile_avatar_edit_btn'),
            onTap: onEditPressed,
            borderRadius: BorderRadius.circular(999),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 64,
                  height: 64,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: resolvedAvatarColor,
                    shape: BoxShape.circle,
                  ),
                  child: avatarImagePath != null &&
                          (kIsWeb || File(avatarImagePath!).existsSync())
                      ? ClipOval(
                          child: kIsWeb
                              ? Image.network(
                                  avatarImagePath!,
                                  width: 64,
                                  height: 64,
                                  fit: BoxFit.cover,
                                )
                              : Image.file(
                                  File(avatarImagePath!),
                                  width: 64,
                                  height: 64,
                                  fit: BoxFit.cover,
                                ),
                        )
                      : Text(
                          initials,
                          style: AppTypography.kpiStyle(
                            context,
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            color: AppColors.white,
                          ),
                        ),
                ),
                if (onEditPressed != null)
                  PositionedDirectional(
                    bottom: -2,
                    end: -2,
                    child: Container(
                      width: 22,
                      height: 22,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: colorScheme.primary,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: semantic.dashboardCard,
                          width: 2,
                        ),
                      ),
                      child: const Icon(
                        Icons.edit_rounded,
                        size: 11,
                        color: AppColors.white,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  displayName ?? l10n.dashboardUserName,
                  style: textTheme.titleMedium?.copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: semantic.secondaryContainer,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    roleTitle ?? l10n.profileRoleLabel,
                    style: textTheme.labelSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: semantic.onSecondaryContainer,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  email,
                  style: AppTypography.kpiStyle(
                    context,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: colorScheme.onSurfaceVariant,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
