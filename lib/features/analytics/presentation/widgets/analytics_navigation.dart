import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/sales_analytics_overview.dart';
import 'package:remas_land_executive_insights/routing/route_names.dart';
import 'package:remas_land_executive_insights/themes/app_colors.dart';

/// Shared navigation and feedback helpers across all Analytics sub-screens.
abstract final class AnalyticsNavigation {
  static void openNotifications(BuildContext context) {
    Navigator.of(context).pushNamed(RouteNames.notifications);
  }

  static void showNotice(BuildContext context, String message) {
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

  static void onSubTabSelected(
    BuildContext context, {
    required AnalyticsSectionTab currentTab,
    required AnalyticsSectionTab selectedTab,
  }) {
    if (selectedTab == currentTab) {
      return;
    }
    final navigator = Navigator.of(context);
    switch (selectedTab) {
      case AnalyticsSectionTab.sales:
        navigator.pushReplacementNamed(RouteNames.analytics);
      case AnalyticsSectionTab.branches:
        navigator.pushReplacementNamed(RouteNames.branchAnalytics);
      case AnalyticsSectionTab.products:
        navigator.pushReplacementNamed(RouteNames.productAnalytics);
      case AnalyticsSectionTab.customers:
        navigator.pushReplacementNamed(RouteNames.customerAnalytics);
      case AnalyticsSectionTab.financial:
        navigator.pushReplacementNamed(RouteNames.financialAnalytics);
      case AnalyticsSectionTab.targets:
        navigator.pushReplacementNamed(RouteNames.targetsAnalytics);
      case AnalyticsSectionTab.compare:
        navigator.pushReplacementNamed(RouteNames.comparisonsAnalytics);
    }
  }

  static void onBottomNavTap(
    BuildContext context, {
    required int index,
    required bool isOnSalesRoot,
  }) {
    final navigator = Navigator.of(context);
    switch (index) {
      case 0:
        navigator.pushReplacementNamed(RouteNames.dashboard);
      case 1:
        if (!isOnSalesRoot) {
          navigator.pushReplacementNamed(RouteNames.analytics);
        }
      case 2:
        navigator.pushReplacementNamed(RouteNames.reports);
      case 3:
        navigator.pushReplacementNamed(RouteNames.profile);
    }
  }
}
