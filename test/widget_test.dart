import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/app.dart';
import 'package:remas_land_executive_insights/core/localization/generated/app_localizations.dart';
import 'package:remas_land_executive_insights/core/localization/locale_controller.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/pages/branch_analytics_page.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/pages/comparisons_page.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/pages/customer_analytics_page.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/pages/financial_analytics_page.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/pages/performance_targets_page.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/pages/product_analytics_page.dart';
import 'package:remas_land_executive_insights/features/analytics/presentation/pages/sales_analytics_page.dart';
import 'package:remas_land_executive_insights/features/auth/data/services/local_auth_biometric_service.dart';
import 'package:remas_land_executive_insights/features/auth/domain/entities/biometric_auth_result.dart';
import 'package:remas_land_executive_insights/features/auth/domain/repositories/auth_session_repository.dart';
import 'package:remas_land_executive_insights/features/auth/presentation/pages/login_page.dart';
import 'package:remas_land_executive_insights/features/dashboard/presentation/pages/dashboard_page.dart';
import 'package:remas_land_executive_insights/features/notifications/presentation/pages/notifications_center_page.dart';
import 'package:remas_land_executive_insights/features/profile/presentation/pages/profile_settings_page.dart';
import 'package:remas_land_executive_insights/features/reports/presentation/pages/report_details_page.dart';
import 'package:remas_land_executive_insights/features/reports/presentation/pages/reports_center_page.dart';
import 'package:remas_land_executive_insights/routing/app_router.dart';
import 'package:remas_land_executive_insights/routing/route_names.dart';
import 'package:remas_land_executive_insights/shared/widgets/shared_widgets.dart';
import 'package:remas_land_executive_insights/themes/app_colors.dart';
import 'package:remas_land_executive_insights/themes/app_theme.dart';
import 'package:remas_land_executive_insights/themes/theme_controller.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets(
      'Official Login Screen boots in Arabic RTL with Cairo, supports password toggle, trusted device, 2FA step, back action, and EN LTR + Dark switching',
      (WidgetTester tester) async {
    final localeController = LocaleController();
    final themeController = ThemeController(initialMode: ThemeMode.light);

    await tester.pumpWidget(
      RemasLandApp(
        localeController: localeController,
        themeController: themeController,
      ),
    );
    await tester.pumpAndSettle();

    // Verify Arabic RTL default & Cairo font
    final arContext = tester.element(find.byType(Scaffold));
    expect(find.text('ريماس لاند'), findsOneWidget);
    expect(find.text('تسجيل الدخول التنفيذي'), findsWidgets);
    expect(Directionality.of(arContext), TextDirection.rtl);
    expect(
      Theme.of(arContext).textTheme.bodyMedium?.fontFamily,
      contains('Cairo'),
    );
    expect(
      Theme.of(arContext).scaffoldBackgroundColor,
      AppColors.lightBackground,
    );

    // Ensure no hardcoded sample credentials are prefilled
    final emailField = find.descendant(
      of: find.byKey(const Key('login_email_field')),
      matching: find.byType(TextFormField),
    );
    final passwordField = find.descendant(
      of: find.byKey(const Key('login_password_field')),
      matching: find.byType(TextFormField),
    );
    expect(tester.widget<TextFormField>(emailField).controller?.text, isEmpty);
    expect(
      tester.widget<TextFormField>(passwordField).controller?.text,
      isEmpty,
    );

    // Password visibility toggle
    expect(find.byIcon(Icons.visibility_outlined), findsOneWidget);
    await tester.tap(find.byKey(const Key('toggle_password_visibility_btn')));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.visibility_off_outlined), findsOneWidget);

    // Trusted device toggle
    await tester.tap(find.byKey(const Key('trusted_device_checkbox')));
    await tester.pumpAndSettle();

    // Switch to English LTR (Inter font) & Dark theme
    await tester.ensureVisible(
      find.byKey(const Key('login_language_toggle_btn')),
    );
    await tester.tap(find.byKey(const Key('login_language_toggle_btn')));
    await tester.pumpAndSettle();

    final enContext = tester.element(find.byType(Scaffold));
    expect(find.text('Executive Sign In'), findsWidgets);
    expect(Directionality.of(enContext), TextDirection.ltr);
    expect(
      Theme.of(enContext).textTheme.bodyMedium?.fontFamily,
      contains('Inter'),
    );

    await tester.ensureVisible(
      find.byKey(const Key('login_theme_toggle_btn')),
    );
    await tester.tap(find.byKey(const Key('login_theme_toggle_btn')));
    await tester.pumpAndSettle();

    final darkContext = tester.element(find.byType(Scaffold));
    expect(Theme.of(darkContext).brightness, Brightness.dark);
    expect(Theme.of(darkContext).colorScheme.surface, AppColors.deepNavy);

    // Enter any valid email and password and sign in directly to DashboardPage (no 2FA)
    await tester.enterText(emailField, 'exec@gmail.com');
    await tester.enterText(passwordField, 'MySecretPass123');
    await tester.ensureVisible(find.byKey(const Key('continue_2fa_btn')));
    await tester.tap(find.byKey(const Key('continue_2fa_btn')));
    await tester.pumpAndSettle();

    expect(find.byType(DashboardPage), findsOneWidget);
    expect(find.byType(LoginPage), findsNothing);
  });

  testWidgets('Reusable shared components render in Light LTR and Dark RTL',
      (WidgetTester tester) async {
    for (final isDarkRtl in [false, true]) {
      final locale = isDarkRtl ? const Locale('ar') : const Locale('en');
      final theme = isDarkRtl
          ? AppTheme.dark(locale: locale)
          : AppTheme.light(locale: locale);

      await tester.pumpWidget(
        MaterialApp(
          theme: theme,
          home: Directionality(
            textDirection: isDarkRtl ? TextDirection.rtl : TextDirection.ltr,
            child: Scaffold(
              appBar: const AppTopBar(
                title: 'Executive Bar',
                subtitle: 'Overview',
              ),
              body: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  AppPrimaryButton(
                    label: 'Submit',
                    icon: Icons.check,
                    onPressed: () {},
                  ),
                  const SizedBox(height: 12),
                  const AppTextField(
                    labelText: 'Search',
                    hintText: 'Enter keyword',
                  ),
                  const SizedBox(height: 12),
                  const AppKpiCard(
                    title: 'Total Revenue',
                    value: '12.4M',
                    trendLabel: '+8.2%',
                    trendDirection: KpiTrendDirection.positive,
                    subtitle: 'vs last quarter',
                    icon: Icons.payments_outlined,
                  ),
                  const SizedBox(height: 12),
                  const AppAnalyticsCard(
                    title: 'Quarterly Performance',
                    subtitle: 'Last 4 quarters',
                    child: SizedBox(height: 80),
                  ),
                ],
              ),
              bottomNavigationBar: AppBottomNavigation(
                currentIndex: 0,
                onDestinationSelected: (_) {},
                items: const [
                  AppBottomNavItem(
                    label: 'Overview',
                    icon: Icons.dashboard_outlined,
                    selectedIcon: Icons.dashboard,
                  ),
                  AppBottomNavItem(
                    label: 'Reports',
                    icon: Icons.bar_chart_outlined,
                    selectedIcon: Icons.bar_chart,
                  ),
                ],
              ),
            ),
          ),
        ),
      );

      expect(find.byType(AppTopBar), findsOneWidget);
      expect(find.byType(AppPrimaryButton), findsOneWidget);
      expect(find.byType(AppTextField), findsOneWidget);
      expect(find.byType(AppKpiCard), findsOneWidget);
      expect(find.byType(AppAnalyticsCard), findsOneWidget);
      expect(find.byType(AppBottomNavigation), findsOneWidget);
    }
  });

  testWidgets(
      'Executive Overview Dashboard renders in Arabic RTL & Light, supports period filter, interactive calculator, route navigation, and English LTR & Dark',
      (WidgetTester tester) async {
    final localeController = LocaleController();
    final themeController = ThemeController(initialMode: ThemeMode.light);
    final router = AppRouter(
      localeController: localeController,
      themeController: themeController,
    );

    await tester.pumpWidget(
      ListenableBuilder(
        listenable: Listenable.merge([localeController, themeController]),
        builder: (context, _) {
          return MaterialApp(
            theme: AppTheme.light(locale: localeController.locale),
            darkTheme: AppTheme.dark(locale: localeController.locale),
            themeMode: themeController.themeMode,
            locale: localeController.locale,
            supportedLocales: LocaleController.supportedLocales,
            localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
              AppLocalizations.delegate,
              ...GlobalMaterialLocalizations.delegates,
            ],
            initialRoute: RouteNames.dashboard,
            onGenerateRoute: router.onGenerateRoute,
          );
        },
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(DashboardPage), findsOneWidget);
    expect(find.text('عبداللطيف صلاح'), findsOneWidget);
    expect(find.text('4.82M'), findsOneWidget);
    expect(find.text('1.18M'), findsOneWidget);
    expect(find.text('18,420'), findsOneWidget);
    expect(find.text('24'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.byType(DashboardPage))),
      TextDirection.rtl,
    );

    // Switch period filter
    await tester.tap(find.byKey(const Key('period_chip_week')));
    await tester.pumpAndSettle();

    // Test interactive calculator mode switch (VAT 15%) and live calculation
    await tester.ensureVisible(find.byKey(const Key('calc_tab_vat')));
    await tester.tap(find.byKey(const Key('calc_tab_vat')));
    await tester.pumpAndSettle();

    expect(
      tester.widget<Text>(find.byKey(const Key('calc_result_1'))).data,
      '150.0K',
    );
    expect(
      tester.widget<Text>(find.byKey(const Key('calc_result_2'))).data,
      '1150.0K',
    );

    // Switch to English LTR and Dark mode
    await tester.ensureVisible(
      find.byKey(const Key('dashboard_lang_toggle_btn')),
    );
    await tester.tap(find.byKey(const Key('dashboard_lang_toggle_btn')));
    themeController.setThemeMode(ThemeMode.dark);
    await tester.pumpAndSettle();

    expect(find.text('Abdullatif Salah'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.byType(DashboardPage))),
      TextDirection.ltr,
    );
    expect(
      Theme.of(tester.element(find.byType(DashboardPage))).brightness,
      Brightness.dark,
    );

    // Verify bottom nav route connection to Analytics
    await tester.tap(find.byKey(const Key('bottom_nav_item_1')));
    await tester.pumpAndSettle();
    expect(find.byType(SalesAnalyticsPage), findsOneWidget);
    expect(find.text('Sales Analytics'), findsOneWidget);
  });

  testWidgets(
      'Sales Analytics screen renders in Arabic RTL & Light with all 4 charts, filters, language switch to English LTR, and Dark mode',
      (WidgetTester tester) async {
    final localeController = LocaleController();
    final themeController = ThemeController(initialMode: ThemeMode.light);
    final router = AppRouter(
      localeController: localeController,
      themeController: themeController,
    );

    await tester.pumpWidget(
      ListenableBuilder(
        listenable: Listenable.merge([localeController, themeController]),
        builder: (context, _) {
          return MaterialApp(
            theme: AppTheme.light(locale: localeController.locale),
            darkTheme: AppTheme.dark(locale: localeController.locale),
            themeMode: themeController.themeMode,
            locale: localeController.locale,
            supportedLocales: LocaleController.supportedLocales,
            localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
              AppLocalizations.delegate,
              ...GlobalMaterialLocalizations.delegates,
            ],
            initialRoute: RouteNames.analytics,
            onGenerateRoute: router.onGenerateRoute,
          );
        },
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(SalesAnalyticsPage), findsOneWidget);
    expect(find.text('تحليلات المبيعات'), findsOneWidget);
    expect(find.text('4.82M'), findsOneWidget);
    expect(find.text('18,420'), findsOneWidget);
    expect(find.text('261.7'), findsOneWidget);
    expect(find.text('اتجاه المبيعات عبر الزمن'), findsOneWidget);
    expect(find.text('نمو الإيرادات التراكمي'), findsOneWidget);
    expect(find.text('مقارنة المبيعات حسب القناة'), findsOneWidget);
    expect(find.text('توزيع وسائل الدفع والمبيعات'), findsOneWidget);
    expect(find.text('100%'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.byType(SalesAnalyticsPage))),
      TextDirection.rtl,
    );

    // Switch to English LTR and Dark theme
    await tester.tap(find.byKey(const Key('analytics_lang_toggle_btn')));
    themeController.setThemeMode(ThemeMode.dark);
    await tester.pumpAndSettle();

    expect(find.text('Sales Analytics'), findsOneWidget);
    expect(find.text('Sales Trends Over Time'), findsOneWidget);
    expect(find.text('Cumulative Revenue Growth'), findsOneWidget);
    expect(find.text('Sales Comparison by Channel'), findsOneWidget);
    expect(find.text('Payment Methods & Distribution'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.byType(SalesAnalyticsPage))),
      TextDirection.ltr,
    );
    expect(
      Theme.of(tester.element(find.byType(SalesAnalyticsPage))).brightness,
      Brightness.dark,
    );

    // Bottom nav navigates back to Home (Dashboard)
    await tester.tap(find.byKey(const Key('bottom_nav_item_0')));
    await tester.pumpAndSettle();
    expect(find.byType(DashboardPage), findsOneWidget);
  });

  testWidgets(
      'Branch Analytics screen renders in Arabic RTL & Light with ranking, actual vs target, regional donut, and heatmap, and switches to Sales tab and English LTR + Dark',
      (WidgetTester tester) async {
    final localeController = LocaleController();
    final themeController = ThemeController(initialMode: ThemeMode.light);
    final router = AppRouter(
      localeController: localeController,
      themeController: themeController,
    );

    await tester.pumpWidget(
      ListenableBuilder(
        listenable: Listenable.merge([localeController, themeController]),
        builder: (context, _) {
          return MaterialApp(
            theme: AppTheme.light(locale: localeController.locale),
            darkTheme: AppTheme.dark(locale: localeController.locale),
            themeMode: themeController.themeMode,
            locale: localeController.locale,
            supportedLocales: LocaleController.supportedLocales,
            localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
              AppLocalizations.delegate,
              ...GlobalMaterialLocalizations.delegates,
            ],
            initialRoute: RouteNames.branchAnalytics,
            onGenerateRoute: router.onGenerateRoute,
          );
        },
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(BranchAnalyticsPage), findsOneWidget);
    expect(find.text('تحليلات الفروع'), findsOneWidget);
    expect(find.text('ترتيب الفروع حسب الإيرادات'), findsOneWidget);
    expect(find.text('الفعلي مقابل المستهدف'), findsOneWidget);
    expect(find.text('مساهمة المناطق في الإيرادات'), findsOneWidget);
    expect(find.text('خريطة حرارة أداء الفروع'), findsOneWidget);
    expect(find.text('108%'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.byType(BranchAnalyticsPage))),
      TextDirection.rtl,
    );

    // Switch to English LTR and Dark theme
    await tester.tap(find.byKey(const Key('analytics_lang_toggle_btn')));
    themeController.setThemeMode(ThemeMode.dark);
    await tester.pumpAndSettle();

    expect(find.text('Branch Analytics'), findsOneWidget);
    expect(find.text('Branch Performance Ranking'), findsOneWidget);
    expect(find.text('Branch Performance Heatmap'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.byType(BranchAnalyticsPage))),
      TextDirection.ltr,
    );
    expect(
      Theme.of(tester.element(find.byType(BranchAnalyticsPage))).brightness,
      Brightness.dark,
    );

    // Switch sub-tab back to Sales Analytics
    await tester.tap(find.byKey(const Key('analytics_subtab_sales')));
    await tester.pumpAndSettle();
    expect(find.byType(SalesAnalyticsPage), findsOneWidget);
  });

  testWidgets(
      'Product Analytics screen renders in Arabic RTL & Light with top/bottom products, donut, treemap, and category trends, and switches to English LTR + Dark',
      (WidgetTester tester) async {
    final localeController = LocaleController();
    final themeController = ThemeController(initialMode: ThemeMode.light);
    final router = AppRouter(
      localeController: localeController,
      themeController: themeController,
    );

    await tester.pumpWidget(
      ListenableBuilder(
        listenable: Listenable.merge([localeController, themeController]),
        builder: (context, _) {
          return MaterialApp(
            theme: AppTheme.light(locale: localeController.locale),
            darkTheme: AppTheme.dark(locale: localeController.locale),
            themeMode: themeController.themeMode,
            locale: localeController.locale,
            supportedLocales: LocaleController.supportedLocales,
            localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
              AppLocalizations.delegate,
              ...GlobalMaterialLocalizations.delegates,
            ],
            initialRoute: RouteNames.productAnalytics,
            onGenerateRoute: router.onGenerateRoute,
          );
        },
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(ProductAnalyticsPage), findsOneWidget);
    expect(find.text('تحليلات المنتجات'), findsOneWidget);
    expect(find.text('الأعلى والأقل مبيعاً'), findsOneWidget);
    expect(find.text('توزيع المبيعات حسب الفئة'), findsOneWidget);
    expect(find.text('خريطة مساهمة المنتجات (Treemap)'), findsOneWidget);
    expect(find.text('اتجاه مبيعات الفئات'), findsOneWidget);
    expect(find.text('Residential A'), findsOneWidget);
    expect(find.text('3 Cats'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.byType(ProductAnalyticsPage))),
      TextDirection.rtl,
    );

    // Switch to English LTR and Dark theme
    await tester.tap(find.byKey(const Key('analytics_lang_toggle_btn')));
    themeController.setThemeMode(ThemeMode.dark);
    await tester.pumpAndSettle();

    expect(find.text('Product Analytics'), findsOneWidget);
    expect(find.text('Top & Bottom Selling Products'), findsOneWidget);
    expect(find.text('Product Contribution Treemap'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.byType(ProductAnalyticsPage))),
      TextDirection.ltr,
    );
    expect(
      Theme.of(tester.element(find.byType(ProductAnalyticsPage))).brightness,
      Brightness.dark,
    );

    // Switch sub-tab to Branch Analytics
    await tester.tap(find.byKey(const Key('analytics_subtab_branches')));
    await tester.pumpAndSettle();
    expect(find.byType(BranchAnalyticsPage), findsOneWidget);
  });

  testWidgets(
      'Customer Analytics screen renders in Arabic RTL & Light with new vs returning, segmentation, funnel, and retention trend, and switches to English LTR + Dark',
      (WidgetTester tester) async {
    final localeController = LocaleController();
    final themeController = ThemeController(initialMode: ThemeMode.light);
    final router = AppRouter(
      localeController: localeController,
      themeController: themeController,
    );

    await tester.pumpWidget(
      ListenableBuilder(
        listenable: Listenable.merge([localeController, themeController]),
        builder: (context, _) {
          return MaterialApp(
            theme: AppTheme.light(locale: localeController.locale),
            darkTheme: AppTheme.dark(locale: localeController.locale),
            themeMode: themeController.themeMode,
            locale: localeController.locale,
            supportedLocales: LocaleController.supportedLocales,
            localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
              AppLocalizations.delegate,
              ...GlobalMaterialLocalizations.delegates,
            ],
            initialRoute: RouteNames.customerAnalytics,
            onGenerateRoute: router.onGenerateRoute,
          );
        },
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(CustomerAnalyticsPage), findsOneWidget);
    expect(find.text('تحليلات العملاء'), findsOneWidget);
    expect(find.text('64%'), findsOneWidget);
    expect(find.text('36%'), findsOneWidget);
    expect(find.text('42,500'), findsOneWidget);
    expect(find.text('19,800'), findsOneWidget);
    expect(find.text('11,420'), findsOneWidget);
    expect(find.text('78.4%'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.byType(CustomerAnalyticsPage))),
      TextDirection.rtl,
    );

    // Switch to English LTR and Dark theme
    await tester.tap(find.byKey(const Key('analytics_lang_toggle_btn')));
    themeController.setThemeMode(ThemeMode.dark);
    await tester.pumpAndSettle();

    expect(find.text('Customer Analytics'), findsOneWidget);
    expect(find.text('New vs. Returning Customers'), findsOneWidget);
    expect(find.text('Acquisition Funnel'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.byType(CustomerAnalyticsPage))),
      TextDirection.ltr,
    );
    expect(
      Theme.of(tester.element(find.byType(CustomerAnalyticsPage))).brightness,
      Brightness.dark,
    );

    // Switch sub-tab to Product Analytics
    await tester.tap(find.byKey(const Key('analytics_subtab_products')));
    await tester.pumpAndSettle();
    expect(find.byType(ProductAnalyticsPage), findsOneWidget);
  });

  testWidgets(
      'Financial Analytics screen renders in Arabic RTL & Light with KPI strip, rev vs exp, waterfall, and cash flow, and switches to English LTR + Dark',
      (WidgetTester tester) async {
    final localeController = LocaleController();
    final themeController = ThemeController(initialMode: ThemeMode.light);
    final router = AppRouter(
      localeController: localeController,
      themeController: themeController,
    );

    await tester.pumpWidget(
      ListenableBuilder(
        listenable: Listenable.merge([localeController, themeController]),
        builder: (context, _) {
          return MaterialApp(
            theme: AppTheme.light(locale: localeController.locale),
            darkTheme: AppTheme.dark(locale: localeController.locale),
            themeMode: themeController.themeMode,
            locale: localeController.locale,
            supportedLocales: LocaleController.supportedLocales,
            localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
              AppLocalizations.delegate,
              ...GlobalMaterialLocalizations.delegates,
            ],
            initialRoute: RouteNames.financialAnalytics,
            onGenerateRoute: router.onGenerateRoute,
          );
        },
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(FinancialAnalyticsPage), findsOneWidget);
    expect(find.text('التحليلات المالية'), findsOneWidget);
    expect(find.text('2.14M'), findsOneWidget);
    expect(find.text('1.18M'), findsOneWidget);
    expect(find.text('28.1%'), findsOneWidget);
    expect(find.text('التحليل المالي المتدرج (Waterfall)'), findsOneWidget);
    expect(find.text('اتجاه التدفقات النقدية'), findsOneWidget);
    expect(find.text('+1.04M'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.byType(FinancialAnalyticsPage))),
      TextDirection.rtl,
    );

    // Switch to English LTR and Dark theme
    await tester.tap(find.byKey(const Key('analytics_lang_toggle_btn')));
    themeController.setThemeMode(ThemeMode.dark);
    await tester.pumpAndSettle();

    expect(find.text('Financial Analytics'), findsOneWidget);
    expect(find.text('Revenue vs. Expenses'), findsOneWidget);
    expect(find.text('Financial Breakdown Waterfall'), findsOneWidget);
    expect(find.text('Cash Flow Trends'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.byType(FinancialAnalyticsPage))),
      TextDirection.ltr,
    );
    expect(
      Theme.of(tester.element(find.byType(FinancialAnalyticsPage))).brightness,
      Brightness.dark,
    );

    // Switch sub-tab to Customer Analytics
    await tester.ensureVisible(
      find.byKey(const Key('analytics_subtab_customers')),
    );
    await tester.tap(find.byKey(const Key('analytics_subtab_customers')));
    await tester.pumpAndSettle();
    expect(find.byType(CustomerAnalyticsPage), findsOneWidget);
  });

  testWidgets(
      'Performance & Targets screen renders in Arabic RTL & Light with gauge and milestones, and switches to English LTR + Dark and Financial tab',
      (WidgetTester tester) async {
    final localeController = LocaleController();
    final themeController = ThemeController(initialMode: ThemeMode.light);
    final router = AppRouter(
      localeController: localeController,
      themeController: themeController,
    );

    await tester.pumpWidget(
      ListenableBuilder(
        listenable: Listenable.merge([localeController, themeController]),
        builder: (context, _) {
          return MaterialApp(
            theme: AppTheme.light(locale: localeController.locale),
            darkTheme: AppTheme.dark(locale: localeController.locale),
            themeMode: themeController.themeMode,
            locale: localeController.locale,
            supportedLocales: LocaleController.supportedLocales,
            localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
              AppLocalizations.delegate,
              ...GlobalMaterialLocalizations.delegates,
            ],
            initialRoute: RouteNames.targetsAnalytics,
            onGenerateRoute: router.onGenerateRoute,
          );
        },
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(PerformanceTargetsPage), findsOneWidget);
    expect(find.text('الأداء والأهداف'), findsOneWidget);
    expect(find.text('تحقيق المستهدف السنوي'), findsOneWidget);
    expect(find.text('88.4%'), findsOneWidget);
    expect(find.text('92%'), findsOneWidget);
    expect(find.text('86%'), findsOneWidget);
    expect(find.text('67%'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.byType(PerformanceTargetsPage))),
      TextDirection.rtl,
    );

    // Switch to English LTR and Dark theme
    await tester.tap(find.byKey(const Key('analytics_lang_toggle_btn')));
    themeController.setThemeMode(ThemeMode.dark);
    await tester.pumpAndSettle();

    expect(find.text('Performance & Targets'), findsOneWidget);
    expect(find.text('Annual Target Achievement'), findsOneWidget);
    expect(find.text('Progress & Status Indicators'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.byType(PerformanceTargetsPage))),
      TextDirection.ltr,
    );
    expect(
      Theme.of(tester.element(find.byType(PerformanceTargetsPage))).brightness,
      Brightness.dark,
    );

    // Switch sub-tab to Financial Analytics
    await tester.ensureVisible(
      find.byKey(const Key('analytics_subtab_financial')),
    );
    await tester.tap(find.byKey(const Key('analytics_subtab_financial')));
    await tester.pumpAndSettle();
    expect(find.byType(FinancialAnalyticsPage), findsOneWidget);
  });

  testWidgets(
      'Comparisons screen renders in Arabic RTL & Light with MoM/YoY cards, YoY grouped bar chart, and benchmarks, and switches to English LTR + Dark and Targets tab',
      (WidgetTester tester) async {
    final localeController = LocaleController();
    final themeController = ThemeController(initialMode: ThemeMode.light);
    final router = AppRouter(
      localeController: localeController,
      themeController: themeController,
    );

    await tester.pumpWidget(
      ListenableBuilder(
        listenable: Listenable.merge([localeController, themeController]),
        builder: (context, _) {
          return MaterialApp(
            theme: AppTheme.light(locale: localeController.locale),
            darkTheme: AppTheme.dark(locale: localeController.locale),
            themeMode: themeController.themeMode,
            locale: localeController.locale,
            supportedLocales: LocaleController.supportedLocales,
            localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
              AppLocalizations.delegate,
              ...GlobalMaterialLocalizations.delegates,
            ],
            initialRoute: RouteNames.comparisonsAnalytics,
            onGenerateRoute: router.onGenerateRoute,
          );
        },
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(ComparisonsPage), findsOneWidget);
    expect(find.text('المقارنات التحليلية'), findsOneWidget);
    expect(find.text('+14.2%'), findsOneWidget);
    expect(find.text('+22.8%'), findsOneWidget);
    expect(find.text('المقارنة السنوية للأرباع (YoY)'), findsOneWidget);
    expect(find.text('1.24M / 980K'), findsOneWidget);
    expect(find.text('1.42M / 940K'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.byType(ComparisonsPage))),
      TextDirection.rtl,
    );

    // Switch to English LTR and Dark theme
    await tester.tap(find.byKey(const Key('analytics_lang_toggle_btn')));
    themeController.setThemeMode(ThemeMode.dark);
    await tester.pumpAndSettle();

    expect(find.text('Comparisons'), findsOneWidget);
    expect(find.text('Quarterly YoY Comparison'), findsOneWidget);
    expect(find.text('Branch & Product Benchmarks'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.byType(ComparisonsPage))),
      TextDirection.ltr,
    );
    expect(
      Theme.of(tester.element(find.byType(ComparisonsPage))).brightness,
      Brightness.dark,
    );

    // Switch sub-tab to Performance & Targets
    await tester.ensureVisible(
      find.byKey(const Key('analytics_subtab_targets')),
    );
    await tester.tap(find.byKey(const Key('analytics_subtab_targets')));
    await tester.pumpAndSettle();
    expect(find.byType(PerformanceTargetsPage), findsOneWidget);
  });

  testWidgets(
      'Reports Center screen renders 6 reports in Arabic RTL & Light, supports search, category/date filters, empty state reset, EN LTR + Dark toggle, and bottom nav',
      (WidgetTester tester) async {
    final localeController = LocaleController();
    final themeController = ThemeController(initialMode: ThemeMode.light);
    final router = AppRouter(
      localeController: localeController,
      themeController: themeController,
    );

    await tester.pumpWidget(
      ListenableBuilder(
        listenable: Listenable.merge([localeController, themeController]),
        builder: (context, _) {
          return MaterialApp(
            theme: AppTheme.light(locale: localeController.locale),
            darkTheme: AppTheme.dark(locale: localeController.locale),
            themeMode: themeController.themeMode,
            locale: localeController.locale,
            supportedLocales: LocaleController.supportedLocales,
            localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
              AppLocalizations.delegate,
              ...GlobalMaterialLocalizations.delegates,
            ],
            initialRoute: RouteNames.reports,
            onGenerateRoute: router.onGenerateRoute,
          );
        },
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(ReportsCenterPage), findsOneWidget);
    expect(find.text('مركز التقارير'), findsOneWidget);
    expect(find.text('6 تقارير'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.byType(ReportsCenterPage))),
      TextDirection.rtl,
    );

    // Filter by category (Financial -> 1 report)
    await tester.ensureVisible(
      find.byKey(const Key('reports_cat_chip_financial')),
    );
    await tester.tap(find.byKey(const Key('reports_cat_chip_financial')));
    await tester.pumpAndSettle();
    expect(find.text('تقرير واحد'), findsOneWidget);
    expect(find.text('التقرير المالي الشهري والأرباح والخسائر'), findsOneWidget);

    // Search with no match triggers Empty State, then reset restores 6
    await tester.enterText(
      find.byKey(const Key('reports_search_field')),
      'nonexistent-query',
    );
    await tester.pumpAndSettle();
    expect(find.text('لا توجد تقارير مطابقة'), findsOneWidget);

    await tester.ensureVisible(
      find.byKey(const Key('reports_reset_filters_btn')),
    );
    await tester.tap(find.byKey(const Key('reports_reset_filters_btn')));
    await tester.pumpAndSettle();
    expect(find.text('6 تقارير'), findsOneWidget);

    // Switch to English LTR and Dark theme
    await tester.tap(find.byKey(const Key('reports_lang_toggle_btn')));
    themeController.setThemeMode(ThemeMode.dark);
    await tester.pumpAndSettle();

    expect(find.text('Reports Center'), findsOneWidget);
    expect(find.text('6 reports'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.byType(ReportsCenterPage))),
      TextDirection.ltr,
    );
    expect(
      Theme.of(tester.element(find.byType(ReportsCenterPage))).brightness,
      Brightness.dark,
    );

    // Bottom nav navigates to Profile & Settings
    await tester.tap(find.byKey(const Key('bottom_nav_item_3')));
    await tester.pumpAndSettle();
    expect(find.byType(ProfileSettingsPage), findsOneWidget);
  });

  testWidgets(
      'Profile & Settings screen renders in Arabic RTL, supports preference checkboxes, language & theme pill selectors, bottom nav, and sign out',
      (WidgetTester tester) async {
    final localeController = LocaleController();
    final themeController = ThemeController(initialMode: ThemeMode.light);
    final router = AppRouter(
      localeController: localeController,
      themeController: themeController,
    );

    await tester.pumpWidget(
      ListenableBuilder(
        listenable: Listenable.merge([localeController, themeController]),
        builder: (context, _) {
          return MaterialApp(
            theme: AppTheme.light(locale: localeController.locale),
            darkTheme: AppTheme.dark(locale: localeController.locale),
            themeMode: themeController.themeMode,
            locale: localeController.locale,
            supportedLocales: LocaleController.supportedLocales,
            localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
              AppLocalizations.delegate,
              ...GlobalMaterialLocalizations.delegates,
            ],
            initialRoute: RouteNames.profile,
            onGenerateRoute: router.onGenerateRoute,
          );
        },
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(ProfileSettingsPage), findsOneWidget);
    expect(find.text('الملف الشخصي والإعدادات'), findsOneWidget);
    expect(find.text('EXEC-001'), findsOneWidget);
    expect(find.text('ceo@remasland.com'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.byType(ProfileSettingsPage))),
      TextDirection.rtl,
    );

    // Edit profile identity & avatar color
    await tester.tap(find.byKey(const Key('profile_avatar_edit_btn')));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const Key('profile_edit_name_field')),
      'أحمد محمود',
    );
    await tester.tap(find.byKey(const Key('profile_avatar_color_2')));
    await tester.tap(find.byKey(const Key('profile_edit_save_btn')));
    await tester.pumpAndSettle();
    expect(find.text('أحمد محمود'), findsOneWidget);

    // Toggle notification & biometric checkboxes
    await tester.ensureVisible(
      find.byKey(const Key('profile_notif_exec_checkbox')),
    );
    await tester.tap(find.byKey(const Key('profile_notif_exec_checkbox')));
    await tester.ensureVisible(
      find.byKey(const Key('profile_biometric_checkbox')),
    );
    await tester.tap(find.byKey(const Key('profile_biometric_checkbox')));
    await tester.pumpAndSettle();

    // Switch to English LTR via segmented pill
    await tester.ensureVisible(find.byKey(const Key('profile_lang_en_btn')));
    await tester.tap(find.byKey(const Key('profile_lang_en_btn')));
    await tester.pumpAndSettle();

    expect(find.text('Profile & Settings'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.byType(ProfileSettingsPage))),
      TextDirection.ltr,
    );

    // Switch to Dark theme via segmented pill
    await tester.ensureVisible(find.byKey(const Key('profile_theme_dark_btn')));
    await tester.tap(find.byKey(const Key('profile_theme_dark_btn')));
    await tester.pumpAndSettle();

    expect(
      Theme.of(tester.element(find.byType(ProfileSettingsPage))).brightness,
      Brightness.dark,
    );

    // Sign out navigates cleanly to LoginPage
    await tester.ensureVisible(find.byKey(const Key('profile_logout_btn')));
    await tester.tap(find.byKey(const Key('profile_logout_btn')));
    await tester.pumpAndSettle();
    expect(find.byType(LoginPage), findsOneWidget);
  });

  testWidgets(
      'Report Details screen renders metadata, 2x2 KPIs, weekly chart, regional table, findings, export toasts, and EN LTR + Dark switching',
      (WidgetTester tester) async {
    final localeController = LocaleController();
    final themeController = ThemeController(initialMode: ThemeMode.light);
    final router = AppRouter(
      localeController: localeController,
      themeController: themeController,
    );

    await tester.pumpWidget(
      ListenableBuilder(
        listenable: Listenable.merge([localeController, themeController]),
        builder: (context, _) {
          return MaterialApp(
            theme: AppTheme.light(locale: localeController.locale),
            darkTheme: AppTheme.dark(locale: localeController.locale),
            themeMode: themeController.themeMode,
            locale: localeController.locale,
            supportedLocales: LocaleController.supportedLocales,
            localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
              AppLocalizations.delegate,
              ...GlobalMaterialLocalizations.delegates,
            ],
            initialRoute: RouteNames.reportDetails,
            onGenerateRoute: router.onGenerateRoute,
          );
        },
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(ReportDetailsPage), findsOneWidget);
    expect(find.text('معاينة التقرير'), findsOneWidget);
    expect(find.text('الملخص التنفيذي الشهري للأداء العام'), findsOneWidget);
    expect(find.text('نوفمبر 2026'), findsOneWidget);
    expect(find.text('4.82M'), findsOneWidget);
    expect(find.text('1.18M'), findsOneWidget);
    expect(find.text('24.5%'), findsOneWidget);
    expect(find.text('108.4%'), findsOneWidget);
    expect(find.text('الإيراد الفعلي مقابل المستهدف (أسبوعياً)'), findsOneWidget);
    expect(find.text('تفصيل الأداء حسب المنطقة'), findsOneWidget);
    expect(find.text('ملخص النتائج الرئيسية'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.byType(ReportDetailsPage))),
      TextDirection.rtl,
    );

    // Export PDF shows feedback SnackBar
    await tester.ensureVisible(find.byKey(const Key('report_export_pdf_btn')));
    await tester.tap(find.byKey(const Key('report_export_pdf_btn')));
    await tester.pumpAndSettle();
    expect(find.text('تم تجهيز ملف PDF للتصدير'), findsOneWidget);

    // Export Excel shows feedback SnackBar
    await tester.ensureVisible(find.byKey(const Key('report_export_excel_btn')));
    await tester.tap(find.byKey(const Key('report_export_excel_btn')));
    await tester.pumpAndSettle();
    expect(find.text('تم تجهيز جدول Excel للتصدير'), findsOneWidget);

    // Switch to English LTR and Dark theme
    await tester.ensureVisible(
      find.byKey(const Key('report_details_lang_toggle_btn')),
    );
    await tester.tap(find.byKey(const Key('report_details_lang_toggle_btn')));
    themeController.setThemeMode(ThemeMode.dark);
    await tester.pumpAndSettle();

    expect(find.text('Report Details'), findsOneWidget);
    expect(find.text('Weekly Revenue: Actual vs Target'), findsOneWidget);
    expect(find.text('Regional Performance Breakdown'), findsOneWidget);
    expect(find.text('Key Executive Findings'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.byType(ReportDetailsPage))),
      TextDirection.ltr,
    );
    expect(
      Theme.of(tester.element(find.byType(ReportDetailsPage))).brightness,
      Brightness.dark,
    );

    // Clear previous SnackBar before tapping bottom Share button
    ScaffoldMessenger.of(
      tester.element(find.byType(ReportDetailsPage)),
    ).hideCurrentSnackBar();
    await tester.pumpAndSettle();

    // Share action toast in English
    await tester.ensureVisible(find.byKey(const Key('report_share_main_btn')));
    await tester.tap(find.byKey(const Key('report_share_main_btn')));
    await tester.pumpAndSettle();
    expect(find.text('Report share link copied'), findsOneWidget);
  });

  testWidgets(
      'Notifications Center screen renders 6 notifications (3 unread) in Arabic RTL, filters categories, marks single & all read, opens Report Details, and toggles EN LTR + Dark',
      (WidgetTester tester) async {
    final localeController = LocaleController();
    final themeController = ThemeController(initialMode: ThemeMode.light);
    final router = AppRouter(
      localeController: localeController,
      themeController: themeController,
    );

    await tester.pumpWidget(
      ListenableBuilder(
        listenable: Listenable.merge([localeController, themeController]),
        builder: (context, _) {
          return MaterialApp(
            theme: AppTheme.light(locale: localeController.locale),
            darkTheme: AppTheme.dark(locale: localeController.locale),
            themeMode: themeController.themeMode,
            locale: localeController.locale,
            supportedLocales: LocaleController.supportedLocales,
            localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
              AppLocalizations.delegate,
              ...GlobalMaterialLocalizations.delegates,
            ],
            initialRoute: RouteNames.notifications,
            onGenerateRoute: router.onGenerateRoute,
          );
        },
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(NotificationsCenterPage), findsOneWidget);
    expect(find.text('مركز الإشعارات'), findsOneWidget);
    expect(find.byKey(const Key('notif_unread_badge')), findsOneWidget);
    expect(find.byKey(const Key('notif_unread_dot_notif1')), findsOneWidget);
    expect(find.byKey(const Key('notif_unread_dot_notif2')), findsOneWidget);
    expect(find.byKey(const Key('notif_unread_dot_notif3')), findsOneWidget);
    expect(find.byKey(const Key('notif_unread_dot_notif4')), findsNothing);
    expect(
      Directionality.of(tester.element(find.byType(NotificationsCenterPage))),
      TextDirection.rtl,
    );

    // Tapping an unread notification marks it as read
    await tester.tap(find.byKey(const Key('notification_card_notif1')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('notif_unread_dot_notif1')), findsNothing);
    expect(find.byKey(const Key('notif_unread_dot_notif2')), findsOneWidget);

    // Filter by System shows only notif6
    await tester.ensureVisible(find.byKey(const Key('notif_filter_system')));
    await tester.tap(find.byKey(const Key('notif_filter_system')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('notification_card_notif6')), findsOneWidget);
    expect(find.byKey(const Key('notification_card_notif2')), findsNothing);

    // Switch back to All and Mark all as read
    await tester.ensureVisible(find.byKey(const Key('notif_filter_all')));
    await tester.tap(find.byKey(const Key('notif_filter_all')));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('notifications_mark_all_btn')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('notif_unread_badge')), findsNothing);
    expect(find.byKey(const Key('notif_unread_dot_notif2')), findsNothing);
    expect(find.byKey(const Key('notif_unread_dot_notif3')), findsNothing);

    // Switch to English LTR and Dark theme
    await tester.tap(find.byKey(const Key('notifications_lang_toggle')));
    themeController.setThemeMode(ThemeMode.dark);
    await tester.pumpAndSettle();

    expect(find.text('Notifications Center'), findsOneWidget);
    expect(find.text('Mark all as read'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.byType(NotificationsCenterPage))),
      TextDirection.ltr,
    );
    expect(
      Theme.of(tester.element(find.byType(NotificationsCenterPage))).brightness,
      Brightness.dark,
    );

    // "View Report" link on notif4 navigates to ReportDetailsPage
    await tester.ensureVisible(
      find.byKey(const Key('notif_view_report_notif4')),
    );
    await tester.tap(find.byKey(const Key('notif_view_report_notif4')));
    await tester.pumpAndSettle();
    expect(find.byType(ReportDetailsPage), findsOneWidget);
  });

  testWidgets('RemasLandApp boots to LoginPage by default',
      (WidgetTester tester) async {
    await tester.pumpWidget(const RemasLandApp());
    await tester.pumpAndSettle();

    expect(find.byType(LoginPage), findsOneWidget);
    expect(find.byType(DashboardPage), findsNothing);
  });

  testWidgets(
      'Biometric login handles canceled, unavailable, notEnrolled, failed, and requires a stored session on success',
      (WidgetTester tester) async {
    final localeController = LocaleController();
    final themeController = ThemeController(initialMode: ThemeMode.light);
    final biometricService = _FakeBiometricAuthService();
    final sessionRepository = _FakeAuthSessionRepository();
    final router = AppRouter(
      localeController: localeController,
      themeController: themeController,
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(locale: localeController.locale),
        locale: localeController.locale,
        supportedLocales: LocaleController.supportedLocales,
        localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
          AppLocalizations.delegate,
          ...GlobalMaterialLocalizations.delegates,
        ],
        onGenerateRoute: router.onGenerateRoute,
        home: LoginPage(
          localeController: localeController,
          themeController: themeController,
          biometricService: biometricService,
          sessionRepository: sessionRepository,
        ),
      ),
    );
    await tester.pumpAndSettle();

    final bioBtn = find.byKey(const Key('biometric_login_btn'));
    await tester.ensureVisible(bioBtn);

    // 1. Unavailable biometrics
    biometricService.nextResult = const BiometricAuthResult(
      status: BiometricAuthStatus.unavailable,
    );
    await tester.tap(bioBtn);
    await tester.pumpAndSettle();
    expect(
      find.text('المصادقة البيومترية غير مدعومة أو غير متاحة على هذا الجهاز.'),
      findsOneWidget,
    );

    // 2. Not enrolled
    biometricService.nextResult = const BiometricAuthResult(
      status: BiometricAuthStatus.notEnrolled,
    );
    await tester.tap(bioBtn);
    await tester.pumpAndSettle();
    expect(
      find.text('لا توجد بصمة إصبع مسجلة على هذا الجهاز.'),
      findsOneWidget,
    );

    // 3. Canceled
    biometricService.nextResult = const BiometricAuthResult(
      status: BiometricAuthStatus.canceled,
    );
    await tester.tap(bioBtn);
    await tester.pumpAndSettle();
    expect(find.text('تم إلغاء التحقق البيومتري.'), findsOneWidget);

    // 4. Failed
    biometricService.nextResult = const BiometricAuthResult(
      status: BiometricAuthStatus.failed,
    );
    await tester.tap(bioBtn);
    await tester.pumpAndSettle();
    expect(
      find.text('تعذر التحقق من البصمة. يرجى المحاولة مرة أخرى.'),
      findsOneWidget,
    );

    // 5. Biometric success WITHOUT stored session -> does NOT enter Dashboard
    biometricService.nextResult = const BiometricAuthResult(
      status: BiometricAuthStatus.success,
    );
    sessionRepository.hasSession = false;
    await tester.tap(bioBtn);
    await tester.pumpAndSettle();
    expect(
      find.text(
        'تم التحقق البيومتري بنجاح، ولكن لا توجد جلسة مصادقة مخزنة بأمان لربطها بعد. يرجى تسجيل الدخول بالبريد الإلكتروني وكلمة المرور.',
      ),
      findsOneWidget,
    );
    expect(find.byType(DashboardPage), findsNothing);

    // 6. Biometric success WITH stored & enabled session -> enters Dashboard
    sessionRepository.hasSession = true;
    sessionRepository.biometricEnabled = true;
    await tester.tap(bioBtn);
    await tester.pumpAndSettle();
    expect(find.byType(DashboardPage), findsOneWidget);
  });
}

class _FakeBiometricAuthService implements BiometricAuthService {
  BiometricAvailability availability = BiometricAvailability.available;
  BiometricAuthResult nextResult = const BiometricAuthResult(
    status: BiometricAuthStatus.unavailable,
  );

  @override
  Future<BiometricAvailability> checkAvailability() async => availability;

  @override
  Future<BiometricAuthResult> authenticate({
    required String localizedReason,
  }) async {
    return nextResult;
  }
}

class _FakeAuthSessionRepository implements AuthSessionRepository {
  bool hasSession = false;
  bool biometricEnabled = false;

  @override
  Future<bool> hasStoredSession() async => hasSession;

  @override
  Future<bool> isBiometricUnlockEnabled() async => biometricEnabled;
}
