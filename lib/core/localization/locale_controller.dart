import 'package:material_ui/material_ui.dart';

/// Manages the active application [Locale] (Arabic RTL default and English LTR).
class LocaleController extends ChangeNotifier {
  LocaleController({Locale initialLocale = const Locale('ar')})
      : _locale = initialLocale;

  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ar'),
  ];

  Locale _locale;

  Locale get locale => _locale;

  bool get isRtl => _locale.languageCode == 'ar';

  TextDirection get textDirection =>
      isRtl ? TextDirection.rtl : TextDirection.ltr;

  void setLocale(Locale locale) {
    if (!supportedLocales.contains(locale) || _locale == locale) {
      return;
    }
    _locale = locale;
    notifyListeners();
  }

  void toggleLocale() {
    setLocale(isRtl ? const Locale('en') : const Locale('ar'));
  }
}
