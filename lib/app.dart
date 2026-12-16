import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/constants/app_constants.dart';
import 'package:remas_land_executive_insights/core/localization/generated/app_localizations.dart';
import 'package:remas_land_executive_insights/core/localization/locale_controller.dart';
import 'package:remas_land_executive_insights/features/profile/data/datasources/profile_sample_datasource.dart';
import 'package:remas_land_executive_insights/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:remas_land_executive_insights/features/profile/presentation/controllers/profile_controller.dart';
import 'package:remas_land_executive_insights/routing/app_router.dart';
import 'package:remas_land_executive_insights/routing/route_names.dart';
import 'package:remas_land_executive_insights/themes/app_theme.dart';
import 'package:remas_land_executive_insights/themes/theme_controller.dart';

/// Root widget configuring theming, localization (LTR/RTL), and routing.
class RemasLandApp extends StatefulWidget {
  const RemasLandApp({
    super.key,
    this.localeController,
    this.themeController,
    this.profileController,
    this.initialRoute = RouteNames.initial,
  });

  final LocaleController? localeController;
  final ThemeController? themeController;
  final ProfileController? profileController;
  final String initialRoute;

  @override
  State<RemasLandApp> createState() => _RemasLandAppState();
}

class _RemasLandAppState extends State<RemasLandApp> {
  late final LocaleController _localeController;
  late final ThemeController _themeController;
  late final ProfileController _profileController;
  late final AppRouter _appRouter;
  late final bool _ownsLocaleController;
  late final bool _ownsThemeController;
  late final bool _ownsProfileController;

  @override
  void initState() {
    super.initState();
    _ownsLocaleController = widget.localeController == null;
    _ownsThemeController = widget.themeController == null;
    _ownsProfileController = widget.profileController == null;
    _localeController = widget.localeController ?? LocaleController();
    _themeController = widget.themeController ?? ThemeController();
    _profileController = widget.profileController ??
        ProfileController(
          repository: const ProfileRepositoryImpl(ProfileSampleDataSource()),
        );
    _appRouter = AppRouter(
      localeController: _localeController,
      themeController: _themeController,
      profileController: _profileController,
    );
  }

  @override
  void dispose() {
    if (_ownsLocaleController) {
      _localeController.dispose();
    }
    if (_ownsThemeController) {
      _themeController.dispose();
    }
    if (_ownsProfileController) {
      _profileController.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([_localeController, _themeController]),
      builder: (context, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: AppConstants.appName,
          theme: AppTheme.light(locale: _localeController.locale),
          darkTheme: AppTheme.dark(locale: _localeController.locale),
          themeMode: _themeController.themeMode,
          locale: _localeController.locale,
          supportedLocales: LocaleController.supportedLocales,
          localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
            AppLocalizations.delegate,
            ...GlobalMaterialLocalizations.delegates,
          ],
          initialRoute: widget.initialRoute,
          onGenerateRoute: _appRouter.onGenerateRoute,
        );
      },
    );
  }
}
