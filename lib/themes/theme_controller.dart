import 'package:material_ui/material_ui.dart';

/// Manages the active [ThemeMode] (Light, Dark, or System).
class ThemeController extends ChangeNotifier {
  ThemeController({ThemeMode initialMode = ThemeMode.system})
      : _themeMode = initialMode;

  ThemeMode _themeMode;

  ThemeMode get themeMode => _themeMode;

  bool get isDarkMode => _themeMode == ThemeMode.dark;

  void setThemeMode(ThemeMode mode) {
    if (_themeMode == mode) {
      return;
    }
    _themeMode = mode;
    notifyListeners();
  }

  void toggleThemeMode(Brightness platformBrightness) {
    final effectiveDark = _themeMode == ThemeMode.dark ||
        (_themeMode == ThemeMode.system && platformBrightness == Brightness.dark);
    setThemeMode(effectiveDark ? ThemeMode.light : ThemeMode.dark);
  }
}
