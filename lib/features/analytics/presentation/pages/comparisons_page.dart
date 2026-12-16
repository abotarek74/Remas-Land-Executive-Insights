import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/localization/locale_controller.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/features/analytics/data/datasources/analytics_sample_datasource.dart';
import 'package:remas_land_executive_insights/features/analytics/data/repositories/analytics_repository_impl.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/sales_analytics_overview.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/usecases/get_comparisons_usecase.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/controllers/comparisons_controller.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/widgets/analytics_header.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/widgets/analytics_navigation.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/widgets/analytics_sub_nav_strip.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/widgets/comparisons_benchmarks_card.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/widgets/comparisons_summary_row.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/widgets/comparisons_yoy_bar_card.dart';
import 'package:remas_land_executive_insights/shared/widgets/executive_refresh_wrapper.dart';
import 'package:remas_land_executive_insights/features/dashboard/presentation/widgets/dashboard_bottom_nav.dart';

/// Comparisons screen converted from the official Stitch HTML design.
class ComparisonsPage extends StatefulWidget {
  const ComparisonsPage({
    required this.localeController,
    super.key,
    this.controller,
  });

  final LocaleController localeController;
  final ComparisonsController? controller;

  @override
  State<ComparisonsPage> createState() => _ComparisonsPageState();
}

class _ComparisonsPageState extends State<ComparisonsPage> {
  late final ComparisonsController _controller;
  late final bool _ownsController;

  @override
  void initState() {
    super.initState();
    _ownsController = widget.controller == null;
    _controller = widget.controller ??
        ComparisonsController(
          getComparisons: const GetComparisonsUseCase(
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
                title: l10n.comparisonsPageTitle,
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
                            activeTab: AnalyticsSectionTab.compare,
                            onTabSelected: (tab) =>
                                AnalyticsNavigation.onSubTabSelected(
                              context,
                              currentTab: AnalyticsSectionTab.compare,
                              selectedTab: tab,
                            ),
                          ),
                          const SizedBox(height: 24),
                          ComparisonsSummaryRow(overview: overview),
                          const SizedBox(height: 24),
                          ComparisonsYoyBarCard(
                            currentYearLabel: overview.currentYearLabel,
                            previousYearLabel: overview.previousYearLabel,
                            points: overview.quarterlyYoy,
                          ),
                          const SizedBox(height: 24),
                          ComparisonsBenchmarksCard(
                            benchmarks: overview.benchmarks,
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
