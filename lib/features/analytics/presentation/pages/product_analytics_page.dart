import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/localization/locale_controller.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/features/analytics/data/datasources/analytics_sample_datasource.dart';
import 'package:remas_land_executive_insights/features/analytics/data/repositories/analytics_repository_impl.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/entities/sales_analytics_overview.dart';
import 'package:remas_land_executive_insights/features/analytics/domain/usecases/get_product_analytics_usecase.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/controllers/product_analytics_controller.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/widgets/analytics_header.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/widgets/analytics_navigation.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/widgets/analytics_sub_nav_strip.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/widgets/product_category_donut_card.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/widgets/product_category_trends_card.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/widgets/product_top_bottom_card.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/widgets/product_treemap_card.dart';
import 'package:remas_land_executive_insights/shared/widgets/executive_refresh_wrapper.dart';
import 'package:remas_land_executive_insights/features/dashboard/presentation/widgets/dashboard_bottom_nav.dart';

/// Product Analytics screen converted from the official Stitch HTML design.
class ProductAnalyticsPage extends StatefulWidget {
  const ProductAnalyticsPage({
    required this.localeController,
    super.key,
    this.controller,
  });

  final LocaleController localeController;
  final ProductAnalyticsController? controller;

  @override
  State<ProductAnalyticsPage> createState() => _ProductAnalyticsPageState();
}

class _ProductAnalyticsPageState extends State<ProductAnalyticsPage> {
  late final ProductAnalyticsController _controller;
  late final bool _ownsController;

  @override
  void initState() {
    super.initState();
    _ownsController = widget.controller == null;
    _controller = widget.controller ??
        ProductAnalyticsController(
          getProductAnalytics: const GetProductAnalyticsUseCase(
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
      currentTab: AnalyticsSectionTab.products,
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
                title: l10n.productAnalyticsPageTitle,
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
                            activeTab: AnalyticsSectionTab.products,
                            onTabSelected: _onSubTabSelected,
                          ),
                          const SizedBox(height: 24),
                          ProductTopBottomCard(
                            topProducts: overview.topProducts,
                            bottomProducts: overview.bottomProducts,
                          ),
                          const SizedBox(height: 24),
                          ProductCategoryDonutCard(
                            centerLabel: overview.categoryCenterLabel,
                            slices: overview.categorySlices,
                          ),
                          const SizedBox(height: 24),
                          ProductTreemapCard(
                            topRow: overview.treemapTopRow,
                            bottomRow: overview.treemapBottomRow,
                          ),
                          const SizedBox(height: 24),
                          ProductCategoryTrendsCard(
                            months: overview.trendMonths,
                            residentialValues: overview.residentialTrend,
                            commercialValues: overview.commercialTrend,
                            officeValues: overview.officeTrend,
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
