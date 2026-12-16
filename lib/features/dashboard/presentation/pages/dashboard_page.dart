import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/localization/locale_controller.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/features/dashboard/data/datasources/dashboard_sample_datasource.dart';
import 'package:remas_land_executive_insights/features/dashboard/data/repositories/dashboard_repository_impl.dart';
import 'package:remas_land_executive_insights/features/dashboard/domain/usecases/get_executive_overview_usecase.dart';
import 'package:remas_land_executive_insights/features/dashboard/presentation/controllers/dashboard_controller.dart';
import 'package:remas_land_executive_insights/features/dashboard/presentation/widgets/branch_comparison_section.dart';
import 'package:remas_land_executive_insights/features/dashboard/presentation/widgets/dashboard_bottom_nav.dart';
import 'package:remas_land_executive_insights/features/dashboard/presentation/widgets/dashboard_header.dart';
import 'package:remas_land_executive_insights/features/dashboard/presentation/widgets/dashboard_kpi_grid.dart';
import 'package:remas_land_executive_insights/features/dashboard/presentation/widgets/dashboard_period_filter.dart';
import 'package:remas_land_executive_insights/features/dashboard/presentation/widgets/executive_calculator_section.dart';
import 'package:remas_land_executive_insights/features/dashboard/presentation/widgets/executive_insights_section.dart';
import 'package:remas_land_executive_insights/features/dashboard/presentation/widgets/revenue_trend_chart_card.dart';
import 'package:remas_land_executive_insights/features/dashboard/presentation/widgets/sales_performance_card.dart';
import 'package:remas_land_executive_insights/features/profile/presentation/controllers/profile_controller.dart';
import 'package:remas_land_executive_insights/routing/route_names.dart';
import 'package:remas_land_executive_insights/shared/widgets/executive_refresh_wrapper.dart';

/// Executive Overview (Dashboard) screen converted from the official Stitch HTML design.
class DashboardPage extends StatefulWidget {
  const DashboardPage({
    required this.localeController,
    super.key,
    this.controller,
    this.profileController,
  });

  final LocaleController localeController;
  final DashboardController? controller;
  final ProfileController? profileController;

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  late final DashboardController _controller;
  late final bool _ownsController;

  @override
  void initState() {
    super.initState();
    _ownsController = widget.controller == null;
    _controller = widget.controller ??
        DashboardController(
          getExecutiveOverview: const GetExecutiveOverviewUseCase(
            DashboardRepositoryImpl(DashboardSampleDataSource()),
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

  void _navigateToRoute(String routeName) {
    Navigator.of(context).pushNamed(routeName);
  }

  void _onBottomNavTap(int index) {
    switch (index) {
      case 0:
        return;
      case 1:
        Navigator.of(context).pushReplacementNamed(RouteNames.analytics);
      case 2:
        Navigator.of(context).pushReplacementNamed(RouteNames.reports);
      case 3:
        Navigator.of(context).pushReplacementNamed(RouteNames.profile);
    }
  }

  @override
  Widget build(BuildContext context) {
    final semantic = context.semanticColors;
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: semantic.dashboardBackground,
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 448),
          child: Column(
            children: [
              if (widget.profileController != null)
                AnimatedBuilder(
                  animation: widget.profileController!,
                  builder: (context, _) {
                    final profile = widget.profileController!.profile;
                    return DashboardHeader(
                      onToggleLanguage: widget.localeController.toggleLocale,
                      onNotificationsPressed: () =>
                          _navigateToRoute(RouteNames.notifications),
                      avatarImagePath: profile.avatarImagePath,
                      initials: profile.initials,
                      displayName: profile.displayName,
                      roleTitle: profile.roleTitle,
                    );
                  },
                )
              else
                DashboardHeader(
                  onToggleLanguage: widget.localeController.toggleLocale,
                  onNotificationsPressed: () =>
                      _navigateToRoute(RouteNames.notifications),
                ),
              Expanded(
                child: AnimatedBuilder(
                  animation: _controller,
                  builder: (context, _) {
                    final overview = _controller.overview;
                    return ExecutiveRefreshWrapper(
                      child: SingleChildScrollView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.fromLTRB(16, 20, 16, 40),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          DashboardPeriodFilter(
                            selectedPeriod: _controller.selectedPeriod,
                            onSelectPeriod: _controller.selectPeriod,
                          ),
                          const SizedBox(height: 24),
                          DashboardKpiGrid(overview: overview),
                          const SizedBox(height: 24),
                          RevenueTrendChartCard(
                            points: overview.trendPoints,
                            latestLabel: overview.latestTrendLabel,
                            onDetailedAnalyticsTap: () =>
                                _navigateToRoute(RouteNames.analytics),
                          ),
                          const SizedBox(height: 24),
                          SalesPerformanceCard(overview: overview),
                          const SizedBox(height: 24),
                          BranchComparisonSection(
                            topBranches: overview.topBranches,
                            attentionBranches: overview.attentionBranches,
                            onViewAllTap: () =>
                                _navigateToRoute(RouteNames.branchAnalytics),
                          ),
                          const SizedBox(height: 24),
                          const ExecutiveInsightsSection(),
                          const SizedBox(height: 24),
                          ExecutiveCalculatorSection(controller: _controller),
                          const SizedBox(height: 20),
                          Text(
                            l10n.sampleDataNote,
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
            currentIndex: 0,
            onDestinationSelected: _onBottomNavTap,
          ),
        ),
      ),
    );
  }
}
