import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/localization/locale_controller.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/features/analytics/data/datasources/analytics_sample_datasource.dart';
import 'package:remas_land_executive_insights/features/analytics/data/repositories/analytics_repository_impl.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/sales_analytics_overview.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/usecases/get_customer_analytics_usecase.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/controllers/customer_analytics_controller.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/widgets/analytics_header.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/widgets/analytics_navigation.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/widgets/analytics_sub_nav_strip.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/widgets/customer_acquisition_funnel_card.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/widgets/customer_new_vs_returning_card.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/widgets/customer_retention_trend_card.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/widgets/customer_segmentation_card.dart';
import 'package:remas_land_executive_insights/shared/widgets/executive_refresh_wrapper.dart';
import 'package:remas_land_executive_insights/features/dashboard/presentation/widgets/dashboard_bottom_nav.dart';

/// Customer Analytics screen converted from the official Stitch HTML design.
class CustomerAnalyticsPage extends StatefulWidget {
  const CustomerAnalyticsPage({
    required this.localeController,
    super.key,
    this.controller,
  });

  final LocaleController localeController;
  final CustomerAnalyticsController? controller;

  @override
  State<CustomerAnalyticsPage> createState() => _CustomerAnalyticsPageState();
}

class _CustomerAnalyticsPageState extends State<CustomerAnalyticsPage> {
  late final CustomerAnalyticsController _controller;
  late final bool _ownsController;

  @override
  void initState() {
    super.initState();
    _ownsController = widget.controller == null;
    _controller = widget.controller ??
        CustomerAnalyticsController(
          getCustomerAnalytics: const GetCustomerAnalyticsUseCase(
            AnalyticsRepositoryImpl(AnalyticsSampleDataSource()),
          ),
        );
  }

  @override
  void dispose() {
    if (_ownsController) {
      _controller.dispose();
    }
    super.dispose();
  }

  void _onSubTabSelected(AnalyticsSectionTab tab) {
    AnalyticsNavigation.onSubTabSelected(
      context,
      currentTab: AnalyticsSectionTab.customers,
      selectedTab: tab,
    );
  }

  void _onBottomNavTap(int index) {
    AnalyticsNavigation.onBottomNavTap(
      context,
      index: index,
      isOnSalesRoot: false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final semantic = context.semanticColors;

    return Scaffold(
      backgroundColor: semantic.dashboardBackground,
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 448),
          child: Column(
            children: [
              AnalyticsHeader(
                title: l10n.customerAnalyticsPageTitle,
                onToggleLanguage: widget.localeController.toggleLocale,
                onNotificationsPressed: () =>
                    AnalyticsNavigation.openNotifications(context),
              ),
              Expanded(
                child: AnimatedBuilder(
                  animation: _controller,
                  builder: (context, _) {
                    final overview = _controller.overview;
                    return ExecutiveRefreshWrapper(
                      child: SingleChildScrollView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.fromLTRB(16, 16, 16, 40),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          AnalyticsSubNavStrip(
                            activeTab: AnalyticsSectionTab.customers,
                            onTabSelected: _onSubTabSelected,
                          ),
                          const SizedBox(height: 24),
                          CustomerNewVsReturningCard(
                            returningPercent: overview.returningPercent,
                            newCustomerPercent: overview.newCustomerPercent,
                          ),
                          const SizedBox(height: 24),
                          CustomerSegmentationCard(
                            segments: overview.segments,
                          ),
                          const SizedBox(height: 24),
                          CustomerAcquisitionFunnelCard(
                            stages: overview.funnelStages,
                          ),
                          const SizedBox(height: 24),
                          CustomerRetentionTrendCard(
                            rateDisplay: overview.retentionRateDisplay,
                            months: overview.retentionMonths,
                            values: overview.retentionTrendValues,
                          ),
                        ],
                      ),
                    ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Align(
        heightFactor: 1,
        alignment: Alignment.bottomCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 448),
          child: DashboardBottomNav(
            currentIndex: 1,
            onDestinationSelected: _onBottomNavTap,
          ),
        ),
      ),
    );
  }
}
