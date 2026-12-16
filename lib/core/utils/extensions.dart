import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/localization/generated/app_localizations.dart';
import 'package:remas_land_executive_insights/themes/app_semantic_colors.dart';

/// Convenience getters on [BuildContext] for themes, directionality, and l10n.
extension BuildContextX on BuildContext {
  ThemeData get theme => Theme.of(this);
  ColorScheme get colorScheme => Theme.of(this).colorScheme;
  TextTheme get textTheme => Theme.of(this).textTheme;
  AppSemanticColors get semanticColors =>
      Theme.of(this).extension<AppSemanticColors>() ??
      (Theme.of(this).brightness == Brightness.dark
          ? AppSemanticColors.dark
          : AppSemanticColors.light);
  AppLocalizations get l10n => AppLocalizations.of(this);
  bool get isRtl => Directionality.of(this) == TextDirection.rtl;
}
