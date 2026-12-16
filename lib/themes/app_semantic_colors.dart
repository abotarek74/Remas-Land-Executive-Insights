import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/themes/app_colors.dart';

/// Theme-aware semantic colors exposed via `Theme.of(context).extension<AppSemanticColors>()`.
@immutable
class AppSemanticColors extends ThemeExtension<AppSemanticColors> {
  const AppSemanticColors({
    required this.success,
    required this.successSoft,
    required this.onSuccessSoft,
    required this.danger,
    required this.dangerSoft,
    required this.onDangerSoft,
    required this.warning,
    required this.warningSoft,
    required this.onWarningSoft,
    required this.primarySoft,
    required this.navy,
    required this.textSecondary,
    required this.border,
    required this.surfaceElevated,
    required this.dashboardBackground,
    required this.dashboardCard,
    required this.dashboardSurfaceLow,
    required this.dashboardSurfaceHigh,
    required this.dashboardBorder,
    required this.secondaryContainer,
    required this.onSecondaryContainer,
    required this.dashboardPrimaryText,
  });

  final Color success;
  final Color successSoft;
  final Color onSuccessSoft;
  final Color danger;
  final Color dangerSoft;
  final Color onDangerSoft;
  final Color warning;
  final Color warningSoft;
  final Color onWarningSoft;
  final Color primarySoft;
  final Color navy;
  final Color textSecondary;
  final Color border;
  final Color surfaceElevated;
  final Color dashboardBackground;
  final Color dashboardCard;
  final Color dashboardSurfaceLow;
  final Color dashboardSurfaceHigh;
  final Color dashboardBorder;
  final Color secondaryContainer;
  final Color onSecondaryContainer;
  final Color dashboardPrimaryText;

  static const AppSemanticColors light = AppSemanticColors(
    success: AppColors.lightSuccess,
    successSoft: AppColors.lightSuccessContainer,
    onSuccessSoft: AppColors.lightOnSuccessContainer,
    danger: AppColors.lightError,
    dangerSoft: AppColors.lightErrorContainer,
    onDangerSoft: AppColors.lightOnErrorContainer,
    warning: AppColors.lightWarning,
    warningSoft: AppColors.lightWarningContainer,
    onWarningSoft: AppColors.lightOnWarningContainer,
    primarySoft: AppColors.primarySoftLight,
    navy: AppColors.deepNavy,
    textSecondary: AppColors.textSecondaryLight,
    border: AppColors.borderLight,
    surfaceElevated: AppColors.surfaceLight,
    dashboardBackground: AppColors.lightBackground,
    dashboardCard: AppColors.white,
    dashboardSurfaceLow: AppColors.lightSurfaceContainerLow,
    dashboardSurfaceHigh: AppColors.lightSurfaceContainer,
    dashboardBorder: AppColors.lightOutlineVariant,
    secondaryContainer: AppColors.lightSecondaryContainer,
    onSecondaryContainer: AppColors.lightOnSecondaryContainer,
    dashboardPrimaryText: AppColors.lightPrimary,
  );

  static const AppSemanticColors dark = AppSemanticColors(
    success: AppColors.darkSuccessToken,
    successSoft: AppColors.darkSuccessContainer,
    onSuccessSoft: AppColors.darkOnSuccessContainer,
    danger: AppColors.darkErrorToken,
    dangerSoft: AppColors.darkErrorContainer,
    onDangerSoft: AppColors.darkOnErrorContainer,
    warning: AppColors.darkWarningToken,
    warningSoft: AppColors.darkWarningContainer,
    onWarningSoft: AppColors.darkOnWarningContainer,
    primarySoft: AppColors.primarySoftDark,
    navy: AppColors.deepNavy,
    textSecondary: AppColors.textSecondaryDark,
    border: AppColors.borderDark,
    surfaceElevated: AppColors.surfaceElevatedDark,
    dashboardBackground: AppColors.darkDashboardBackground,
    dashboardCard: AppColors.darkSurfaceContainer,
    dashboardSurfaceLow: AppColors.darkSurfaceContainerLow,
    dashboardSurfaceHigh: AppColors.darkSurfaceContainerHigh,
    dashboardBorder: AppColors.darkOutlineVariant,
    secondaryContainer: AppColors.darkSurfaceContainerHigh,
    onSecondaryContainer: AppColors.darkOnSurfaceToken,
    dashboardPrimaryText: AppColors.darkPrimaryToken,
  );

  @override
  AppSemanticColors copyWith({
    Color? success,
    Color? successSoft,
    Color? onSuccessSoft,
    Color? danger,
    Color? dangerSoft,
    Color? onDangerSoft,
    Color? warning,
    Color? warningSoft,
    Color? onWarningSoft,
    Color? primarySoft,
    Color? navy,
    Color? textSecondary,
    Color? border,
    Color? surfaceElevated,
    Color? dashboardBackground,
    Color? dashboardCard,
    Color? dashboardSurfaceLow,
    Color? dashboardSurfaceHigh,
    Color? dashboardBorder,
    Color? secondaryContainer,
    Color? onSecondaryContainer,
    Color? dashboardPrimaryText,
  }) {
    return AppSemanticColors(
      success: success ?? this.success,
      successSoft: successSoft ?? this.successSoft,
      onSuccessSoft: onSuccessSoft ?? this.onSuccessSoft,
      danger: danger ?? this.danger,
      dangerSoft: dangerSoft ?? this.dangerSoft,
      onDangerSoft: onDangerSoft ?? this.onDangerSoft,
      warning: warning ?? this.warning,
      warningSoft: warningSoft ?? this.warningSoft,
      onWarningSoft: onWarningSoft ?? this.onWarningSoft,
      primarySoft: primarySoft ?? this.primarySoft,
      navy: navy ?? this.navy,
      textSecondary: textSecondary ?? this.textSecondary,
      border: border ?? this.border,
      surfaceElevated: surfaceElevated ?? this.surfaceElevated,
      dashboardBackground: dashboardBackground ?? this.dashboardBackground,
      dashboardCard: dashboardCard ?? this.dashboardCard,
      dashboardSurfaceLow: dashboardSurfaceLow ?? this.dashboardSurfaceLow,
      dashboardSurfaceHigh: dashboardSurfaceHigh ?? this.dashboardSurfaceHigh,
      dashboardBorder: dashboardBorder ?? this.dashboardBorder,
      secondaryContainer: secondaryContainer ?? this.secondaryContainer,
      onSecondaryContainer: onSecondaryContainer ?? this.onSecondaryContainer,
      dashboardPrimaryText: dashboardPrimaryText ?? this.dashboardPrimaryText,
    );
  }

  @override
  AppSemanticColors lerp(
    covariant ThemeExtension<AppSemanticColors>? other,
    double t,
  ) {
    if (other is! AppSemanticColors) {
      return this;
    }
    return AppSemanticColors(
      success: Color.lerp(success, other.success, t) ?? success,
      successSoft: Color.lerp(successSoft, other.successSoft, t) ?? successSoft,
      onSuccessSoft:
          Color.lerp(onSuccessSoft, other.onSuccessSoft, t) ?? onSuccessSoft,
      danger: Color.lerp(danger, other.danger, t) ?? danger,
      dangerSoft: Color.lerp(dangerSoft, other.dangerSoft, t) ?? dangerSoft,
      onDangerSoft:
          Color.lerp(onDangerSoft, other.onDangerSoft, t) ?? onDangerSoft,
      warning: Color.lerp(warning, other.warning, t) ?? warning,
      warningSoft: Color.lerp(warningSoft, other.warningSoft, t) ?? warningSoft,
      onWarningSoft:
          Color.lerp(onWarningSoft, other.onWarningSoft, t) ?? onWarningSoft,
      primarySoft: Color.lerp(primarySoft, other.primarySoft, t) ?? primarySoft,
      navy: Color.lerp(navy, other.navy, t) ?? navy,
      textSecondary:
          Color.lerp(textSecondary, other.textSecondary, t) ?? textSecondary,
      border: Color.lerp(border, other.border, t) ?? border,
      surfaceElevated: Color.lerp(surfaceElevated, other.surfaceElevated, t) ??
          surfaceElevated,
      dashboardBackground:
          Color.lerp(dashboardBackground, other.dashboardBackground, t) ??
              dashboardBackground,
      dashboardCard:
          Color.lerp(dashboardCard, other.dashboardCard, t) ?? dashboardCard,
      dashboardSurfaceLow:
          Color.lerp(dashboardSurfaceLow, other.dashboardSurfaceLow, t) ??
              dashboardSurfaceLow,
      dashboardSurfaceHigh:
          Color.lerp(dashboardSurfaceHigh, other.dashboardSurfaceHigh, t) ??
              dashboardSurfaceHigh,
      dashboardBorder: Color.lerp(dashboardBorder, other.dashboardBorder, t) ??
          dashboardBorder,
      secondaryContainer:
          Color.lerp(secondaryContainer, other.secondaryContainer, t) ??
              secondaryContainer,
      onSecondaryContainer:
          Color.lerp(onSecondaryContainer, other.onSecondaryContainer, t) ??
              onSecondaryContainer,
      dashboardPrimaryText:
          Color.lerp(dashboardPrimaryText, other.dashboardPrimaryText, t) ??
              dashboardPrimaryText,
    );
  }
}
