import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/themes/app_colors.dart';
import 'package:remas_land_executive_insights/themes/app_typography.dart';

/// Sticky Reports Center header with language, theme, and notifications controls.
class ReportsHeader extends StatelessWidget {
  const ReportsHeader({
    required this.onToggleLanguage,
    required this.onToggleTheme,
    required this.onNotificationsPressed,
    super.key,
  });

  final VoidCallback onToggleLanguage;
  final VoidCallback onToggleTheme;
  final VoidCallback onNotificationsPressed;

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
                  child: Text(
                    l10n.dashboardUserInitials,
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
                  child: Text(
                    l10n.reportsPageTitle,
                    style: textTheme.titleMedium?.copyWith(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: colorScheme.onSurface,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                InkWell(
                  key: const Key('reports_lang_toggle_btn'),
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
                      l10n.reportsLangToggle,
                      style: textTheme.labelSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: colorScheme.onSurface,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 4),
                InkWell(
                  key: const Key('reports_theme_toggle_btn'),
                  onTap: onToggleTheme,
                  borderRadius: BorderRadius.circular(999),
                  child: Container(
                    width: 40,
                    height: 40,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: semantic.dashboardCard,
                      shape: BoxShape.circle,
                      border: Border.all(color: semantic.dashboardBorder),
                    ),
                    child: Icon(
                      isDark
                          ? Icons.light_mode_outlined
                          : Icons.dark_mode_outlined,
                      size: 20,
                      color: colorScheme.onSurface,
                    ),
                  ),
                ),
                const SizedBox(width: 4),
                InkWell(
                  key: const Key('reports_notifications_btn'),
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
