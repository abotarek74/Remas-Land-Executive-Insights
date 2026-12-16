import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/themes/app_colors.dart';

/// Bottom navigation bar with elevated Home circle matching the Stitch shell.
class DashboardBottomNav extends StatelessWidget {
  const DashboardBottomNav({
    required this.currentIndex,
    required this.onDestinationSelected,
    super.key,
  });

  final int currentIndex;
  final ValueChanged<int> onDestinationSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final semantic = context.semanticColors;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final isDark = context.theme.brightness == Brightness.dark;
    final navBg = isDark ? AppColors.darkSurfaceContainerLow : AppColors.white;

    final items = <(String, IconData, IconData)>[
      (l10n.navHome, Icons.home_outlined, Icons.home_rounded),
      (l10n.navAnalytics, Icons.analytics_outlined, Icons.analytics_rounded),
      (l10n.navReports, Icons.description_outlined, Icons.description_rounded),
      (l10n.navProfile, Icons.person_outline_rounded, Icons.person_rounded),
    ];

    return Container(
      decoration: BoxDecoration(
        color: navBg,
        border: Border(
          top: BorderSide(color: semantic.dashboardBorder),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.deepNavyDark.withValues(alpha: isDark ? 0.35 : 0.08),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 6),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: List<Widget>.generate(items.length, (index) {
              final (label, icon, selectedIcon) = items[index];
              final isSelected = index == currentIndex;

              if (isSelected) {
                return Expanded(
                  child: InkWell(
                    key: Key('bottom_nav_item_$index'),
                    onTap: () => onDestinationSelected(index),
                    borderRadius: BorderRadius.circular(12),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Transform.translate(
                          offset: const Offset(0, -22),
                          child: Container(
                            width: 56,
                            height: 56,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.primaryBlue,
                              border: Border.all(color: navBg, width: 4),
                              boxShadow: [
                                BoxShadow(
                                  color: semantic.secondaryContainer,
                                  spreadRadius: 3,
                                  blurRadius: 0,
                                ),
                                BoxShadow(
                                  color: AppColors.deepNavyDark
                                      .withValues(alpha: 0.16),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Icon(
                              selectedIcon,
                              size: 24,
                              color: const Color(0xFFE9EEFF),
                            ),
                          ),
                        ),
                        Transform.translate(
                          offset: const Offset(0, -14),
                          child: Text(
                            label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: textTheme.labelSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: colorScheme.onSurface,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }

              return Expanded(
                child: InkWell(
                  key: Key('bottom_nav_item_$index'),
                  onTap: () => onDestinationSelected(index),
                  borderRadius: BorderRadius.circular(12),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          icon,
                          size: 22,
                          color: colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.labelSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
