import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/localization/locale_controller.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/pages/branch_analytics_page.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/pages/comparisons_page.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/pages/customer_analytics_page.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/pages/financial_analytics_page.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/pages/performance_targets_page.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/pages/product_analytics_page.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/pages/sales_analytics_page.dart';
import 'package:remas_land_executive_insights/features/auth/presentation/pages/login_page.dart';
import 'package:remas_land_executive_insights/features/dashboard/presentation/pages/dashboard_page.dart';
import 'package:remas_land_executive_insights/features/notifications/presentation/pages/notifications_center_page.dart';
import 'package:remas_land_executive_insights/features/profile/presentation/controllers/profile_controller.dart';
import 'package:remas_land_executive_insights/features/profile/presentation/pages/profile_settings_page.dart';
import 'package:remas_land_executive_insights/features/reports/presentation/pages/report_details_page.dart';
import 'package:remas_land_executive_insights/features/reports/presentation/pages/reports_center_page.dart';
import 'package:remas_land_executive_insights/routing/route_names.dart';
import 'package:remas_land_executive_insights/themes/theme_controller.dart';

/// Centralized application route generator.
class AppRouter {
  const AppRouter({
    required this.localeController,
    required this.themeController,
    this.profileController,
  });

  final LocaleController localeController;
  final ThemeController themeController;
  final ProfileController? profileController;

  Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
      case RouteNames.login:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => LoginPage(
            localeController: localeController,
            themeController: themeController,
          ),
        );
      case RouteNames.dashboard:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => DashboardPage(
            localeController: localeController,
            profileController: profileController,
          ),
        );
      case RouteNames.analytics:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => SalesAnalyticsPage(
            localeController: localeController,
          ),
        );
      case RouteNames.branchAnalytics:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => BranchAnalyticsPage(
            localeController: localeController,
          ),
        );
      case RouteNames.productAnalytics:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => ProductAnalyticsPage(
            localeController: localeController,
          ),
        );
      case RouteNames.customerAnalytics:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => CustomerAnalyticsPage(
            localeController: localeController,
          ),
        );
      case RouteNames.financialAnalytics:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => FinancialAnalyticsPage(
            localeController: localeController,
          ),
        );
      case RouteNames.targetsAnalytics:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => PerformanceTargetsPage(
            localeController: localeController,
          ),
        );
      case RouteNames.comparisonsAnalytics:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => ComparisonsPage(
            localeController: localeController,
          ),
        );
      case RouteNames.reports:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => ReportsCenterPage(
            localeController: localeController,
            themeController: themeController,
          ),
        );
      case RouteNames.reportDetails:
        final reportId = settings.arguments as String?;
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => ReportDetailsPage(
            localeController: localeController,
            reportId: reportId,
          ),
        );
      case RouteNames.notifications:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => NotificationsCenterPage(
            localeController: localeController,
          ),
        );
      case RouteNames.profile:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => ProfileSettingsPage(
            localeController: localeController,
            themeController: themeController,
            controller: profileController,
          ),
        );
      default:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (context) => Scaffold(
            body: Center(
              child: Text(context.l10n.routeNotFound),
            ),
          ),
        );
    }
  }
}
