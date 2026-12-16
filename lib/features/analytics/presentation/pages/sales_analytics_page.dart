import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/localization/locale_controller.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/features/analytics/data/datasources/analytics_sample_datasource.dart';
import 'package:remas_land_executive_insights/features/analytics/data/repositories/analytics_repository_impl.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/sales_analytics_overview.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/usecases/get_sales_analytics_usecase.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/controllers/sales_analytics_controller.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/widgets/analytics_filter_row.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/widgets/analytics_header.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/widgets/analytics_kpi_strip.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/widgets/analytics_navigation.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/widgets/analytics_sub_nav_strip.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/widgets/channel_comparison_bar_card.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/widgets/payment_methods_donut_card.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/widgets/revenue_growth_area_card.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/widgets/sales_trend_line_card.dart';
import 'package:remas_land_executive_insights/shared/widgets/executive_refresh_wrapper.dart';
import 'package:remas_land_executive_insights/features/dashboard/presentation/widgets/dashboard_bottom_nav.dart';

/// Sales Analytics screen converted from the official Stitch HTML design.
class SalesAnalyticsPage extends StatefulWidget {
  const SalesAnalyticsPage({
    required this.localeController,
    super.key,
    this.controller,
  });

  final LocaleController localeController;
  final SalesAnalyticsController? controller;

  @override
  State<SalesAnalyticsPage> createState() => _SalesAnalyticsPageState();
}

class _SalesAnalyticsPageState extends State<SalesAnalyticsPage> {
  late final SalesAnalyticsController _controller;
  late final bool _ownsController;

  @override
  void initState() {
    super.initState();
    _ownsController = widget.controller == null;
    _controller = widget.controller ??
        SalesAnalyticsController(
          getSalesAnalytics: const GetSalesAnalyticsUseCase(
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
      currentTab: AnalyticsSectionTab.sales,
      selectedTab: tab,
    );
  }

  void _onBottomNavTap(int index) {
    AnalyticsNavigation.onBottomNavTap(
      context,
      index: index,
      isOnSalesRoot: true,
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
                            activeTab: AnalyticsSectionTab.sales,
                            onTabSelected: _onSubTabSelected,
                          ),
                          const SizedBox(height: 20),
                          AnalyticsFilterRow(
                            selectedDateRange: _controller.dateRange,
                            selectedBranch: _controller.branchFilter,
                            onDateRangeChanged: _controller.setDateRange,
                            onBranchChanged: _controller.setBranchFilter,
                          ),
                          const SizedBox(height: 20),
                          AnalyticsKpiStrip(overview: overview),
                          const SizedBox(height: 24),
                          SalesTrendLineCard(points: overview.weeklyTrends),
                          const SizedBox(height: 24),
                          RevenueGrowthAreaCard(
                            points: overview.cumulativeGrowth,
                            badgeLabel: overview.growthBadgeDisplay,
                          ),
                          const SizedBox(height: 24),
                          ChannelComparisonBarCard(bars: overview.channelBars),
                          const SizedBox(height: 24),
                          PaymentMethodsDonutCard(
                            shares: overview.paymentDistribution,
                          ),
                          const SizedBox(height: 20),
                          Text(
                            l10n.analyticsSampleNote,
                            textAlign: TextAlign.center,
                            style: context.textTheme.labelSmall?.copyWith(
                              color: context.colorScheme.onSurfaceVariant,
                              fontWeight: FontWeight.w400,
                            ),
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
