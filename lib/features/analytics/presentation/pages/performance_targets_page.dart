import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/localization/locale_controller.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/features/analytics/data/datasources/analytics_sample_datasource.dart';
import 'package:remas_land_executive_insights/features/analytics/data/repositories/analytics_repository_impl.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/sales_analytics_overview.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/usecases/get_performance_targets_usecase.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/controllers/performance_targets_controller.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/widgets/analytics_header.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/widgets/analytics_navigation.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/widgets/analytics_sub_nav_strip.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/widgets/targets_achievement_gauge_card.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/widgets/targets_milestones_card.dart';
import 'package:remas_land_executive_insights/shared/widgets/executive_refresh_wrapper.dart';
import 'package:remas_land_executive_insights/features/dashboard/presentation/widgets/dashboard_bottom_nav.dart';

/// Performance & Targets screen converted from the official Stitch HTML design.
class PerformanceTargetsPage extends StatefulWidget {
  const PerformanceTargetsPage({
    required this.localeController,
    super.key,
    this.controller,
  });

  final LocaleController localeController;
  final PerformanceTargetsController? controller;

  @override
  State<PerformanceTargetsPage> createState() => _PerformanceTargetsPageState();
}

class _PerformanceTargetsPageState extends State<PerformanceTargetsPage> {
  late final PerformanceTargetsController _controller;
  late final bool _ownsController;

  @override
  void initState() {
    super.initState();
    _ownsController = widget.controller == null;
    _controller = widget.controller ??
        PerformanceTargetsController(
          getPerformanceTargets: const GetPerformanceTargetsUseCase(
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
                title: l10n.targetsAnalyticsPageTitle,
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
                            activeTab: AnalyticsSectionTab.targets,
                            onTabSelected: (tab) =>
                                AnalyticsNavigation.onSubTabSelected(
                              context,
                              currentTab: AnalyticsSectionTab.targets,
                              selectedTab: tab,
                            ),
                          ),
                          const SizedBox(height: 24),
                          TargetsAchievementGaugeCard(
                            ratio: overview.achievementRatio,
                            percentDisplay: overview.achievementPercentDisplay,
                            fractionDisplay:
                                overview.achievementFractionDisplay,
                          ),
                          const SizedBox(height: 24),
                          TargetsMilestonesCard(
                            milestones: overview.milestones,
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
            onDestinationSelected: (index) =>
                AnalyticsNavigation.onBottomNavTap(
              context,
              index: index,
              isOnSalesRoot: false,
            ),
          ),
        ),
      ),
    );
  }
}
