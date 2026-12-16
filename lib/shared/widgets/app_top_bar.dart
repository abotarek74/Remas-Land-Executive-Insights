import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/themes/app_colors.dart';

/// Reusable theme-aware application top bar with optional Deep Navy executive style.
class AppTopBar extends StatelessWidget implements PreferredSizeWidget {
  const AppTopBar({
    required this.title,
    super.key,
    this.subtitle,
    this.leading,
    this.actions,
    this.centerTitle = false,
    this.useNavyHeader = false,
    this.showBottomBorder = true,
  });

  final String title;
  final String? subtitle;
  final Widget? leading;
  final List<Widget>? actions;
  final bool centerTitle;
  final bool useNavyHeader;
  final bool showBottomBorder;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 1);

  @override
  Widget build(BuildContext context) {
    final semantic = context.semanticColors;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    final backgroundColor =
        useNavyHeader ? AppColors.deepNavy : colorScheme.surface;
    final foregroundColor =
        useNavyHeader ? AppColors.white : colorScheme.onSurface;
    final subtitleColor = useNavyHeader
        ? AppColors.white.withValues(alpha: 0.78)
        : semantic.textSecondary;

    return AppBar(
      backgroundColor: backgroundColor,
      foregroundColor: foregroundColor,
      centerTitle: centerTitle,
      leading: leading,
      actions: actions,
      title: subtitle == null
          ? Text(
              title,
              style: textTheme.titleLarge?.copyWith(color: foregroundColor),
            )
          : Column(
              crossAxisAlignment: centerTitle
                  ? CrossAxisAlignment.center
                  : CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  style: textTheme.titleMedium?.copyWith(
                    color: foregroundColor,
                  ),
                ),
                Text(
                  subtitle!,
                  style: textTheme.bodySmall?.copyWith(color: subtitleColor),
                ),
              ],
            ),
      bottom: showBottomBorder
          ? PreferredSize(
              preferredSize: const Size.fromHeight(1),
              child: Divider(
                height: 1,
                thickness: 1,
                color: useNavyHeader
                    ? AppColors.borderDark
                    : semantic.border,
              ),
            )
          : null,
    );
  }
}
