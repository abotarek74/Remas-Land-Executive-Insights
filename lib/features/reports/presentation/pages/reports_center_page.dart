import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/localization/locale_controller.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/features/dashboard/presentation/widgets/dashboard_bottom_nav.dart';
import 'package:remas_land_executive_insights/features/reports/data/datasources/reports_sample_datasource.dart';
import 'package:remas_land_executive_insights/features/reports/data/repositories/reports_repository_impl.dart';
import 'package:remas_land_executive_insights/features/reports/domain/usecases/get_reports_usecase.dart';
import 'package:remas_land_executive_insights/features/reports/presentation/controllers/reports_controller.dart';
import 'package:remas_land_executive_insights/features/reports/presentation/widgets/report_item_card.dart';
import 'package:remas_land_executive_insights/features/reports/presentation/widgets/reports_empty_state.dart';
import 'package:remas_land_executive_insights/features/reports/presentation/widgets/reports_filter_bar.dart';
import 'package:remas_land_executive_insights/features/reports/presentation/widgets/reports_header.dart';
import 'package:remas_land_executive_insights/routing/route_names.dart';
import 'package:remas_land_executive_insights/themes/app_colors.dart';
import 'package:remas_land_executive_insights/themes/app_typography.dart';
import 'package:remas_land_executive_insights/themes/theme_controller.dart';

/// Reports Center screen converted from the official Stitch HTML design.
class ReportsCenterPage extends StatefulWidget {
  const ReportsCenterPage({
    required this.localeController,
    required this.themeController,
    super.key,
    this.controller,
  });

  final LocaleController localeController;
  final ThemeController themeController;
  final ReportsController? controller;

  @override
  State<ReportsCenterPage> createState() => _ReportsCenterPageState();
}

class _ReportsCenterPageState extends State<ReportsCenterPage> {
  late final ReportsController _controller;
  late final bool _ownsController;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _ownsController = widget.controller == null;
    _controller = widget.controller ??
        ReportsController(
          getReports: const GetReportsUseCase(
            ReportsRepositoryImpl(ReportsSampleDataSource()),
          ),
        );
  }

  @override
  void dispose() {
    _searchController.dispose();
    if (_ownsController) {
      _controller.dispose();
    }
    super.dispose();
  }

  void _showFeedback(String message, {bool withCheckIcon = false}) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.deepNavy,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        content: Row(
          children: [
            if (withCheckIcon) ...[
              const Icon(
                Icons.check_circle_rounded,
                color: AppColors.darkSuccessToken,
                size: 20,
              ),
              const SizedBox(width: 10),
            ],
            Expanded(
              child: Text(
                message,
                style: context.textTheme.labelMedium?.copyWith(
                  color: AppColors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _resetAll() {
    _searchController.clear();
    _controller.resetFilters();
  }

  void _onBottomNavTap(int index) {
    final navigator = Navigator.of(context);
    switch (index) {
      case 0:
        navigator.pushReplacementNamed(RouteNames.dashboard);
      case 1:
        navigator.pushReplacementNamed(RouteNames.analytics);
      case 2:
        return;
      case 3:
        navigator.pushReplacementNamed(RouteNames.profile);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final semantic = context.semanticColors;
    final colorScheme = context.colorScheme;

    return Scaffold(
      backgroundColor: semantic.dashboardBackground,
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 448),
          child: Column(
            children: [
              ReportsHeader(
                onToggleLanguage: widget.localeController.toggleLocale,
                onNotificationsPressed: () =>
                    Navigator.of(context).pushNamed(RouteNames.notifications),
              ),
              Expanded(
                child: AnimatedBuilder(
                  animation: _controller,
                  builder: (context, _) {
                    final items = _controller.filteredReports;
                    final countLabel = switch (items.length) {
                      0 => l10n.reportsCountZero,
                      1 => l10n.reportsCountSingle,
                      _ => l10n.reportsCountMany(items.length),
                    };

                    return RefreshIndicator(
                      onRefresh: () async =>
                          Future<void>.delayed(const Duration(milliseconds: 350)),
                      child: SingleChildScrollView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.fromLTRB(16, 16, 16, 40),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          ReportsFilterBar(
                            searchController: _searchController,
                            selectedDate: _controller.selectedDate,
                            selectedCategory: _controller.selectedCategory,
                            onSearchChanged: _controller.setSearchQuery,
                            onDateChanged: _controller.setDateFilter,
                            onCategoryChanged: _controller.setCategory,
                          ),
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  l10n.reportsRecentTitle,
                                  style: context.textTheme.titleMedium?.copyWith(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                    color: colorScheme.onSurface,
                                  ),
                                ),
                              ),
                              Text(
                                countLabel,
                                key: const Key('reports_count_label'),
                                style: AppTypography.kpiStyle(
                                  context,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          if (items.isEmpty)
                            ReportsEmptyState(onResetFilters: _resetAll)
                          else
                            for (var i = 0; i < items.length; i++) ...[
                              if (i > 0) const SizedBox(height: 12),
                              ReportItemCard(
                                report: items[i],
                                onOpenDetails: () => Navigator.of(context)
                                    .pushNamed(
                                      RouteNames.reportDetails,
                                      arguments: items[i].id,
                                    ),
                                onDownload: () => _showFeedback(
                                  l10n.reportsToastDownload,
                                  withCheckIcon: true,
                                ),
                                onShare: () => _showFeedback(
                                  l10n.reportsToastShare,
                                  withCheckIcon: true,
                                ),
                              ),
                            ],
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
            currentIndex: 2,
            onDestinationSelected: _onBottomNavTap,
          ),
        ),
      ),
    );
  }
}
