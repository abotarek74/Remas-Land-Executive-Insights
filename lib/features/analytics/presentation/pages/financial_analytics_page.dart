import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/localization/locale_controller.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/features/analytics/data/datasources/analytics_sample_datasource.dart';
import 'package:remas_land_executive_insights/features/analytics/data/repositories/analytics_repository_impl.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/sales_analytics_overview.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/usecases/get_financial_analytics_usecase.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/controllers/financial_analytics_controller.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/widgets/analytics_header.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/widgets/analytics_navigation.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/widgets/analytics_sub_nav_strip.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/widgets/financial_cash_flow_card.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/widgets/financial_kpi_strip.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/widgets/financial_rev_exp_bar_card.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/widgets/financial_waterfall_card.dart';
import 'package:remas_land_executive_insights/shared/widgets/executive_refresh_wrapper.dart';
import 'package:remas_land_executive_insights/features/dashboard/presentation/widgets/dashboard_bottom_nav.dart';

/// Financial Analytics screen converted from the official Stitch HTML design.
class FinancialAnalyticsPage extends StatefulWidget {
  const FinancialAnalyticsPage({
    required this.localeController,
    super.key,
    this.controller,
  });

  final LocaleController localeController;
  final FinancialAnalyticsController? controller;

  @override
  State<FinancialAnalyticsPage> createState() => _FinancialAnalyticsPageState();
}

class _FinancialAnalyticsPageState extends State<FinancialAnalyticsPage> {
  late final FinancialAnalyticsController _controller;
  late final bool _ownsController;

  @override
  void initState() {
    super.initState();
    _ownsController = widget.controller == null;
    _controller = widget.controller ??
        FinancialAnalyticsController(
          getFinancialAnalytics: const GetFinancialAnalyticsUseCase(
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
      currentTab: AnalyticsSectionTab.financial,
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
                title: l10n.financialAnalyticsPageTitle,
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
                            activeTab: AnalyticsSectionTab.financial,
                            onTabSelected: _onSubTabSelected,
                          ),
                          const SizedBox(height: 20),
                          FinancialKpiStrip(overview: overview),
                          const SizedBox(height: 24),
                          FinancialRevExpBarCard(
                            points: overview.revVsExpPoints,
                          ),
                          const SizedBox(height: 24),
                          FinancialWaterfallCard(
                            steps: overview.waterfallSteps,
                          ),
                          const SizedBox(height: 24),
                          FinancialCashFlowCard(
                            netDisplay: overview.cashFlowNetDisplay,
                            months: overview.cashFlowMonths,
                            values: overview.cashFlowValues,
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
