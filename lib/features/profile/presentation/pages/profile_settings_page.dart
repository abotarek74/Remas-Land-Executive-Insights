import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/localization/locale_controller.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/features/dashboard/presentation/widgets/dashboard_bottom_nav.dart';
import 'package:remas_land_executive_insights/features/profile/data/datasources/profile_sample_datasource.dart';
import 'package:remas_land_executive_insights/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:remas_land_executive_insights/features/profile/presentation/controllers/profile_controller.dart';
import 'package:remas_land_executive_insights/features/profile/presentation/widgets/profile_header.dart';
import 'package:remas_land_executive_insights/features/profile/presentation/widgets/profile_identity_card.dart';
import 'package:remas_land_executive_insights/features/profile/presentation/widgets/profile_section_card.dart';
import 'package:remas_land_executive_insights/routing/route_names.dart';
import 'package:remas_land_executive_insights/themes/app_colors.dart';
import 'package:remas_land_executive_insights/themes/app_typography.dart';
import 'package:remas_land_executive_insights/themes/theme_controller.dart';

/// Profile & Settings screen converted from the official Stitch HTML design.
class ProfileSettingsPage extends StatefulWidget {
  const ProfileSettingsPage({
    required this.localeController,
    required this.themeController,
    super.key,
    this.controller,
  });

  final LocaleController localeController;
  final ThemeController themeController;
  final ProfileController? controller;

  @override
  State<ProfileSettingsPage> createState() => _ProfileSettingsPageState();
}

class _ProfileSettingsPageState extends State<ProfileSettingsPage> {
  late final ProfileController _controller;
  late final bool _ownsController;

  @override
  void initState() {
    super.initState();
    _ownsController = widget.controller == null;
    _controller = widget.controller ??
        ProfileController(
          repository: const ProfileRepositoryImpl(ProfileSampleDataSource()),
        );
  }

  @override
  void dispose() {
    if (_ownsController) {
      _controller.dispose();
    }
    super.dispose();
  }

  void _showNotice(String message) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.deepNavy,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(999),
        ),
        margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        content: Text(
          message,
          textAlign: TextAlign.center,
          style: context.textTheme.labelMedium?.copyWith(
            color: AppColors.white,
          ),
        ),
      ),
    );
  }

  void _onBottomNavTap(int index) {
    final navigator = Navigator.of(context);
    switch (index) {
      case 0:
        navigator.pushReplacementNamed(RouteNames.dashboard);
      case 1:
        navigator.pushReplacementNamed(RouteNames.analytics);
      case 2:
        navigator.pushReplacementNamed(RouteNames.reports);
      case 3:
        return;
    }
  }

  void _handleSignOut() {
    Navigator.of(context).pushNamedAndRemoveUntil(
      RouteNames.login,
      (route) => false,
    );
  }

  Future<void> _handleRefresh() async {
    await Future<void>.delayed(const Duration(milliseconds: 350));
  }

  void _showPhotoPreviewDialog(String? imagePath, String initials, Color color) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return Dialog(
          backgroundColor: context.semanticColors.dashboardCard,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (imagePath != null)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: kIsWeb
                        ? Image.network(
                            imagePath,
                            height: 240,
                            width: 240,
                            fit: BoxFit.cover,
                          )
                        : Image.file(
                            File(imagePath),
                            height: 240,
                            width: 240,
                            fit: BoxFit.cover,
                          ),
                  )
                else
                  Container(
                    width: 140,
                    height: 140,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      initials,
                      style: AppTypography.kpiStyle(
                        context,
                        fontSize: 44,
                        fontWeight: FontWeight.w700,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                const SizedBox(height: 16),
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(),
                  child: Text(context.l10n.profileEditCancelBtn),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _openEditProfileSheet(
    BuildContext context,
  ) async {
    final l10n = context.l10n;
    final profile = _controller.profile;
    var displayName = profile.displayName ?? l10n.dashboardUserName;
    var roleTitle = profile.roleTitle ?? l10n.profileRoleLabel;
    var email = profile.email;
    var selectedColorIndex = profile.avatarColorIndex;
    final formKey = GlobalKey<FormState>();

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: context.semanticColors.dashboardCard,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (sheetContext, setSheetState) {
            final bottomInset = MediaQuery.viewInsetsOf(sheetContext).bottom;
            return Padding(
              padding: EdgeInsets.fromLTRB(20, 20, 20, 20 + bottomInset),
              child: SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        l10n.profileEditTitle,
                        style: context.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        l10n.profileEditAvatarLabel,
                        style: context.textTheme.labelMedium?.copyWith(
                          color: context.semanticColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: List.generate(
                          ProfileIdentityCard.avatarPalette.length,
                          (index) {
                            final color =
                                ProfileIdentityCard.avatarPalette[index];
                            final isSelected = selectedColorIndex == index;
                            return Padding(
                              padding:
                                  const EdgeInsetsDirectional.only(end: 10),
                              child: InkWell(
                                key: Key('profile_avatar_color_$index'),
                                onTap: () => setSheetState(
                                  () => selectedColorIndex = index,
                                ),
                                borderRadius: BorderRadius.circular(999),
                                child: Container(
                                  width: 34,
                                  height: 34,
                                  decoration: BoxDecoration(
                                    color: color,
                                    shape: BoxShape.circle,
                                    border: isSelected
                                        ? Border.all(
                                            color: context.colorScheme.primary,
                                            width: 3,
                                          )
                                        : null,
                                  ),
                                  child: isSelected
                                      ? const Icon(
                                          Icons.check_rounded,
                                          size: 16,
                                          color: AppColors.white,
                                        )
                                      : null,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 16),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          OutlinedButton.icon(
                            key: const Key('profile_pick_photo_btn'),
                            onPressed: () async {
                              final picker = ImagePicker();
                              final picked = await picker.pickImage(
                                source: ImageSource.gallery,
                                imageQuality: 85,
                              );
                              if (picked != null) {
                                _controller.updateAvatarImage(picked.path);
                                setSheetState(() {});
                              }
                            },
                            icon: const Icon(
                              Icons.photo_library_outlined,
                              size: 16,
                            ),
                            label: Text(l10n.profilePickPhotoBtn),
                          ),
                          OutlinedButton.icon(
                            key: const Key('profile_view_photo_btn'),
                            onPressed: () {
                              final current = _controller.profile;
                              final paletteColor =
                                  ProfileIdentityCard.avatarPalette[
                                      selectedColorIndex %
                                          ProfileIdentityCard
                                              .avatarPalette.length];
                              _showPhotoPreviewDialog(
                                current.avatarImagePath,
                                current.initials,
                                paletteColor,
                              );
                            },
                            icon: const Icon(
                              Icons.visibility_outlined,
                              size: 16,
                            ),
                            label: Text(l10n.profileViewPhotoBtn),
                          ),
                          if (_controller.profile.avatarImagePath != null)
                            OutlinedButton.icon(
                              key: const Key('profile_delete_photo_btn'),
                              onPressed: () {
                                _controller.updateAvatarImage(null);
                                setSheetState(() {});
                              },
                              icon: const Icon(
                                Icons.delete_outline_rounded,
                                size: 16,
                                color: AppColors.danger,
                              ),
                              label: Text(
                                l10n.profileDeletePhotoBtn,
                                style: const TextStyle(
                                  color: AppColors.danger,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        key: const Key('profile_edit_name_field'),
                        initialValue: displayName,
                        onChanged: (v) => displayName = v,
                        decoration: InputDecoration(
                          labelText: l10n.profileEditNameLabel,
                        ),
                        validator: (v) =>
                            (v == null || v.trim().isEmpty) ? '!' : null,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        key: const Key('profile_edit_role_field'),
                        initialValue: roleTitle,
                        onChanged: (v) => roleTitle = v,
                        decoration: InputDecoration(
                          labelText: l10n.profileEditRoleLabel,
                        ),
                        validator: (v) =>
                            (v == null || v.trim().isEmpty) ? '!' : null,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        key: const Key('profile_edit_email_field'),
                        initialValue: email,
                        onChanged: (v) => email = v,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          labelText: l10n.profileEditEmailLabel,
                        ),
                        validator: (v) =>
                            (v == null || v.trim().isEmpty) ? '!' : null,
                      ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () =>
                                  Navigator.of(sheetContext).pop(),
                              child: Text(l10n.profileEditCancelBtn),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: FilledButton(
                              key: const Key('profile_edit_save_btn'),
                              onPressed: () {
                                if (!(formKey.currentState?.validate() ??
                                    false)) {
                                  return;
                                }
                                final parts = displayName
                                    .trim()
                                    .split(RegExp(r'\s+'));
                                final computedInitials = parts.length >= 2
                                    ? '${parts.first[0]}${parts.last[0]}'
                                    : (parts.first.length >= 2
                                        ? parts.first.substring(0, 2)
                                        : parts.first);
                                _controller.updateIdentity(
                                  displayName: displayName,
                                  roleTitle: roleTitle,
                                  email: email,
                                  initials: computedInitials,
                                  avatarColorIndex: selectedColorIndex,
                                );
                                Navigator.of(sheetContext).pop();
                                _showNotice(l10n.profileEditSavedNotice);
                              },
                              child: Text(l10n.profileEditSaveBtn),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final semantic = context.semanticColors;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final isDark = context.theme.brightness == Brightness.dark;
    final currentLocaleCode = widget.localeController.locale.languageCode;

    return Scaffold(
      backgroundColor: semantic.dashboardBackground,
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 448),
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              final profile = _controller.profile;

              return Column(
                children: [
                  ProfileHeader(
                    initials: profile.initials,
                    onNotificationsPressed: () => Navigator.of(context)
                        .pushNamed(RouteNames.notifications),
                  ),
                  Expanded(
                    child: RefreshIndicator(
                      onRefresh: _handleRefresh,
                      child: SingleChildScrollView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.fromLTRB(16, 16, 16, 40),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            ProfileIdentityCard(
                              initials: profile.initials,
                              email: profile.email,
                              displayName: profile.displayName,
                              roleTitle: profile.roleTitle,
                              avatarColorIndex: profile.avatarColorIndex,
                              avatarImagePath: profile.avatarImagePath,
                              onEditPressed: () =>
                                  _openEditProfileSheet(context),
                            ),
                          const SizedBox(height: 20),
                          ProfileSectionCard(
                            title: l10n.profileSecAccount,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(16),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      l10n.profileExecIdLabel,
                                      style: textTheme.bodyMedium?.copyWith(
                                        color: colorScheme.onSurfaceVariant,
                                      ),
                                    ),
                                    Text(
                                      profile.executiveId,
                                      style: AppTypography.kpiStyle(
                                        context,
                                        fontSize: 15,
                                        fontWeight: FontWeight.w600,
                                        color: colorScheme.onSurface,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(16),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      l10n.profileAccessLevelLabel,
                                      style: textTheme.bodyMedium?.copyWith(
                                        color: colorScheme.onSurfaceVariant,
                                      ),
                                    ),
                                    Text(
                                      l10n.profileFullAccess,
                                      style: textTheme.labelMedium?.copyWith(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                        color: semantic.success,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          ProfileSectionCard(
                            title: l10n.profileSecAppearance,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(16),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.translate_rounded,
                                      size: 20,
                                      color: semantic.dashboardPrimaryText,
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Text(
                                        l10n.profileLanguage,
                                        style: textTheme.titleSmall?.copyWith(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w600,
                                          color: colorScheme.onSurface,
                                        ),
                                      ),
                                    ),
                                    ProfilePillSelector<String>(
                                      selectedValue: currentLocaleCode,
                                      onSelected: (code) => widget
                                          .localeController
                                          .setLocale(Locale(code)),
                                      options: [
                                        (
                                          'ar',
                                          l10n.profileLanguageArabic,
                                          const Key('profile_lang_ar_btn'),
                                        ),
                                        (
                                          'en',
                                          l10n.profileLanguageEnglish,
                                          const Key('profile_lang_en_btn'),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(16),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.contrast_rounded,
                                      size: 20,
                                      color: semantic.dashboardPrimaryText,
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Text(
                                        l10n.profileTheme,
                                        style: textTheme.titleSmall?.copyWith(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w600,
                                          color: colorScheme.onSurface,
                                        ),
                                      ),
                                    ),
                                    ProfilePillSelector<ThemeMode>(
                                      selectedValue: isDark
                                          ? ThemeMode.dark
                                          : ThemeMode.light,
                                      onSelected:
                                          widget.themeController.setThemeMode,
                                      options: [
                                        (
                                          ThemeMode.light,
                                          l10n.profileThemeLight,
                                          const Key('profile_theme_light_btn'),
                                        ),
                                        (
                                          ThemeMode.dark,
                                          l10n.profileThemeDark,
                                          const Key('profile_theme_dark_btn'),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          ProfileSectionCard(
                            title: l10n.profileSecNotifications,
                            children: [
                              ProfileCheckboxRow(
                                key: const Key('profile_notif_exec_checkbox'),
                                label: l10n.profileNotifExec,
                                value: profile.executivePerformanceAlerts,
                                onChanged:
                                    _controller.setExecutivePerformanceAlerts,
                              ),
                              ProfileCheckboxRow(
                                key: const Key(
                                  'profile_notif_branches_checkbox',
                                ),
                                label: l10n.profileNotifBranches,
                                value: profile.underperformingBranchAlerts,
                                onChanged:
                                    _controller.setUnderperformingBranchAlerts,
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          ProfileSectionCard(
                            title: l10n.profileSecSecurity,
                            children: [
                              ProfileCheckboxRow(
                                key: const Key('profile_biometric_checkbox'),
                                leadingIcon: Icons.fingerprint_rounded,
                                label: l10n.profileBiometric,
                                value: profile.biometricLockEnabled,
                                onChanged: _controller.setBiometricLockEnabled,
                              ),
                              InkWell(
                                key: const Key('profile_change_password_btn'),
                                onTap: () => _showNotice(
                                  l10n.profileChangePasswordNotice,
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(16),
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.key_rounded,
                                        size: 20,
                                        color: semantic.dashboardPrimaryText,
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Text(
                                          l10n.profileChangePassword,
                                          style: textTheme.titleSmall?.copyWith(
                                            fontSize: 15,
                                            fontWeight: FontWeight.w600,
                                            color: colorScheme.onSurface,
                                          ),
                                        ),
                                      ),
                                      Icon(
                                        Icons.chevron_right_rounded,
                                        color: colorScheme.onSurfaceVariant,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 24),
                          Material(
                            color: semantic.dangerSoft,
                            borderRadius: BorderRadius.circular(12),
                            child: InkWell(
                              key: const Key('profile_logout_btn'),
                              borderRadius: BorderRadius.circular(12),
                              onTap: _handleSignOut,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 13,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.logout_rounded,
                                      size: 20,
                                      color: semantic.onDangerSoft,
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      l10n.profileLogout,
                                      style: textTheme.labelLarge?.copyWith(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                        color: semantic.onDangerSoft,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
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
      bottomNavigationBar: Align(
        heightFactor: 1,
        alignment: Alignment.bottomCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 448),
          child: DashboardBottomNav(
            currentIndex: 3,
            onDestinationSelected: _onBottomNavTap,
          ),
        ),
      ),
    );
  }
}
