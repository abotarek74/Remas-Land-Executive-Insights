import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/localization/locale_controller.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/features/analytics/data/datasources/analytics_sample_datasource.dart';
import 'package:remas_land_executive_insights/features/analytics/data/repositories/analytics_repository_impl.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/sales_analytics_overview.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/usecases/get_branch_analytics_usecase.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/controllers/branch_analytics_controller.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/widgets/analytics_header.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/widgets/analytics_navigation.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/widgets/analytics_sub_nav_strip.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/widgets/branch_actual_vs_target_card.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/widgets/branch_heatmap_card.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/widgets/branch_ranking_card.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/widgets/regional_contribution_donut_card.dart';
import 'package:remas_land_executive_insights/shared/widgets/executive_refresh_wrapper.dart';
import 'package:remas_land_executive_insights/features/dashboard/presentation/widgets/dashboard_bottom_nav.dart';

/// Branch Analytics screen converted from the official Stitch HTML design.
class BranchAnalyticsPage extends StatefulWidget {
  const BranchAnalyticsPage({
    required this.localeController,
    super.key,
    this.controller,
  });

  final LocaleController localeController;
  final BranchAnalyticsController? controller;

  @override
  State<BranchAnalyticsPage> createState() => _BranchAnalyticsPageState();
}

class _BranchAnalyticsPageState extends State<BranchAnalyticsPage> {
  late final BranchAnalyticsController _controller;
  late final bool _ownsController;

  @override
  void initState() {
    super.initState();
    _ownsController = widget.controller == null;
    _controller = widget.controller ??
        BranchAnalyticsController(
          getBranchAnalytics: const GetBranchAnalyticsUseCase(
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
      currentTab: AnalyticsSectionTab.branches,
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
                title: l10n.branchAnalyticsPageTitle,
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
                            activeTab: AnalyticsSectionTab.branches,
                            onTabSelected: _onSubTabSelected,
                          ),
                          const SizedBox(height: 24),
                          BranchRankingCard(entries: overview.rankedBranches),
                          const SizedBox(height: 24),
                          BranchActualVsTargetCard(
                            comparisons: overview.actualVsTarget,
                          ),
                          const SizedBox(height: 24),
                          RegionalContributionDonutCard(
                            totalDisplay: overview.totalContributionDisplay,
                            slices: overview.regionalContributions,
                          ),
                          const SizedBox(height: 24),
                          BranchHeatmapCard(rows: overview.heatmapRows),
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
