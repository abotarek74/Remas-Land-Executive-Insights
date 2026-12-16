import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/localization/locale_controller.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/features/dashboard/presentation/widgets/dashboard_bottom_nav.dart';
import 'package:remas_land_executive_insights/features/reports/data/datasources/reports_sample_datasource.dart';
import 'package:remas_land_executive_insights/features/reports/data/repositories/reports_repository_impl.dart';
import 'package:remas_land_executive_insights/features/reports/domain/usecases/get_report_detail_usecase.dart';
import 'package:remas_land_executive_insights/features/reports/presentation/controllers/report_detail_controller.dart';
import 'package:remas_land_executive_insights/features/reports/presentation/widgets/report_detail_findings_card.dart';
import 'package:remas_land_executive_insights/features/reports/presentation/widgets/report_detail_kpi_grid.dart';
import 'package:remas_land_executive_insights/features/reports/presentation/widgets/report_detail_metadata_card.dart';
import 'package:remas_land_executive_insights/features/reports/presentation/widgets/report_detail_regional_table_card.dart';
import 'package:remas_land_executive_insights/features/reports/presentation/widgets/report_detail_weekly_chart_card.dart';
import 'package:remas_land_executive_insights/routing/route_names.dart';
import 'package:remas_land_executive_insights/shared/widgets/executive_refresh_wrapper.dart';
import 'package:remas_land_executive_insights/themes/app_colors.dart';

/// Report Details & Preview screen converted from the official Stitch HTML design.
class ReportDetailsPage extends StatefulWidget {
  const ReportDetailsPage({
    required this.localeController,
    super.key,
    this.reportId,
    this.controller,
  });

  final LocaleController localeController;
  final String? reportId;
  final ReportDetailController? controller;

  @override
  State<ReportDetailsPage> createState() => _ReportDetailsPageState();
}

class _ReportDetailsPageState extends State<ReportDetailsPage> {
  late final ReportDetailController _controller;
  late final bool _ownsController;

  @override
  void initState() {
    super.initState();
    _ownsController = widget.controller == null;
    _controller = widget.controller ??
        ReportDetailController(
          reportId: widget.reportId,
          getReportDetail: const GetReportDetailUseCase(
            ReportsRepositoryImpl(ReportsSampleDataSource()),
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

  void _showToast(String message) {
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
            const Icon(
              Icons.check_circle_rounded,
              color: AppColors.darkSuccessToken,
              size: 20,
            ),
            const SizedBox(width: 10),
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

  void _handleBack() {
    final navigator = Navigator.of(context);
    if (navigator.canPop()) {
      navigator.pop();
    } else {
      navigator.pushReplacementNamed(RouteNames.reports);
    }
  }

  void _onBottomNavTap(int index) {
    final navigator = Navigator.of(context);
    switch (index) {
      case 0:
        navigator.pushNamedAndRemoveUntil(
          RouteNames.dashboard,
          (route) => false,
        );
      case 1:
        navigator.pushNamedAndRemoveUntil(
          RouteNames.analytics,
          (route) => false,
        );
      case 2:
        _handleBack();
      case 3:
        navigator.pushNamedAndRemoveUntil(
          RouteNames.profile,
          (route) => false,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final semantic = context.semanticColors;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final detail = _controller.detail;

    return Scaffold(
      backgroundColor: semantic.dashboardBackground,
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 448),
          child: Column(
            children: [
              Material(
                color: semantic.dashboardBackground,
                child: Container(
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: semantic.dashboardBorder),
                    ),
                  ),
                  child: SafeArea(
                    bottom: false,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      child: Row(
                        children: [
                          InkWell(
                            key: const Key('report_details_back_btn'),
                            onTap: _handleBack,
                            borderRadius: BorderRadius.circular(999),
                            child: Container(
                              width: 40,
                              height: 40,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: semantic.dashboardCard,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: semantic.dashboardBorder,
                                ),
                              ),
                              child: Icon(
                                Icons.arrow_back_rounded,
                                size: 20,
                                color: colorScheme.onSurface,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              l10n.reportDetailsTitle,
                              style: textTheme.titleMedium?.copyWith(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: colorScheme.onSurface,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 8),
                          InkWell(
                            key: const Key('report_details_lang_toggle_btn'),
                            onTap: widget.localeController.toggleLocale,
                            borderRadius: BorderRadius.circular(999),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: semantic.dashboardCard,
                                borderRadius: BorderRadius.circular(999),
                                border: Border.all(
                                  color: semantic.dashboardBorder,
                                ),
                              ),
                              child: Text(
                                l10n.reportsLangToggle,
                                style: textTheme.labelSmall?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: colorScheme.onSurface,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          InkWell(
                            key: const Key('report_details_header_share_btn'),
                            onTap: () => _showToast(l10n.reportToastShare),
                            borderRadius: BorderRadius.circular(999),
                            child: Container(
                              width: 40,
                              height: 40,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: semantic.dashboardCard,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: semantic.dashboardBorder,
                                ),
                              ),
                              child: Icon(
                                Icons.share_outlined,
                                size: 20,
                                color: colorScheme.onSurface,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: ExecutiveRefreshWrapper(
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 40),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      ReportDetailMetadataCard(
                        reportId: detail.reportId,
                        generationDate: detail.generationDate,
                      ),
                      const SizedBox(height: 20),
                      ReportDetailKpiGrid(detail: detail),
                      const SizedBox(height: 20),
                      ReportDetailWeeklyChartCard(bars: detail.weeklyBars),
                      const SizedBox(height: 20),
                      ReportDetailRegionalTableCard(rows: detail.regionalRows),
                      const SizedBox(height: 20),
                      const ReportDetailFindingsCard(),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          Expanded(
                            child: FilledButton.icon(
                              key: const Key('report_export_pdf_btn'),
                              onPressed: () => _showToast(l10n.reportToastPdf),
                              style: FilledButton.styleFrom(
                                backgroundColor: AppColors.primaryBlue,
                                foregroundColor: const Color(0xFFE9EEFF),
                                minimumSize: const Size(0, 44),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              icon: const Icon(
                                Icons.picture_as_pdf_outlined,
                                size: 18,
                              ),
                              label: Text(
                                l10n.reportExportPdf,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: OutlinedButton.icon(
                              key: const Key('report_export_excel_btn'),
                              onPressed: () =>
                                  _showToast(l10n.reportToastExcel),
                              style: OutlinedButton.styleFrom(
                                backgroundColor: semantic.dashboardCard,
                                foregroundColor: colorScheme.onSurface,
                                side: BorderSide(
                                  color: semantic.dashboardBorder,
                                ),
                                minimumSize: const Size(0, 44),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              icon: Icon(
                                Icons.table_view_outlined,
                                size: 18,
                                color: semantic.success,
                              ),
                              label: Text(
                                l10n.reportExportExcel,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      FilledButton.icon(
                        key: const Key('report_share_main_btn'),
                        onPressed: () => _showToast(l10n.reportToastShare),
                        style: FilledButton.styleFrom(
                          backgroundColor: semantic.secondaryContainer,
                          foregroundColor: semantic.onSecondaryContainer,
                          minimumSize: const Size(double.infinity, 44),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        icon: const Icon(Icons.share_outlined, size: 18),
                        label: Text(l10n.reportShareButton),
                      ),
                    ],
                  ),
                ),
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
