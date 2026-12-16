// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Remas Land Executive Insights';

  @override
  String get appReadyMessage => 'Application shell initialized.';

  @override
  String get switchLanguage => 'العربية';

  @override
  String get switchTheme => 'Toggle Theme';

  @override
  String get routeNotFound => 'Route not found';

  @override
  String get loginSecurityBadge => 'Executive Access • 2FA';

  @override
  String get loginPortalLabel => 'Executive Management Portal';

  @override
  String get loginBrandName => 'Remas Land';

  @override
  String get loginBrandTagline =>
      'Certified Executive Reporting & Analytics Platform';

  @override
  String get loginHeading => 'Executive Sign In';

  @override
  String get loginSubheading =>
      'Enter your account credentials to access the KPI dashboard';

  @override
  String get loginEmailLabel => 'Executive Email';

  @override
  String get loginEmailHint => 'name@remasland.eg';

  @override
  String get loginEmailRequiredError => 'Please enter your executive email';

  @override
  String get loginEmailInvalidError => 'Please enter a valid email address';

  @override
  String get loginPasswordLabel => 'Password';

  @override
  String get loginPasswordHint => 'Enter your password';

  @override
  String get loginPasswordRequiredError => 'Please enter your password';

  @override
  String get loginForgotPassword => 'Forgot password?';

  @override
  String get loginShowPassword => 'Show password';

  @override
  String get loginHidePassword => 'Hide password';

  @override
  String get loginTrustDevice => 'Trust this device for 30 days';

  @override
  String get loginContinueTo2fa => 'Continue to Two-Factor Verification';

  @override
  String get loginOrQuickAccess => 'Or quick sign-in';

  @override
  String get loginBiometricButton => 'Sign in with Fingerprint';

  @override
  String get login2faHeading => 'Two-Factor Verification (2FA)';

  @override
  String get login2faSubheading =>
      'Enter the 6-digit verification code from your authenticator';

  @override
  String get login2faBackToCredentials => 'Edit';

  @override
  String get login2faVerifyButton => 'Verify & Sign In to Dashboard';

  @override
  String get login2faIncompleteError =>
      'Please enter all 6 verification digits';

  @override
  String get loginFooterLine1 =>
      'Dedicated to the Remas Land Executive Board only';

  @override
  String get loginFooterLine2 =>
      'Supervised by Information Security & Governance';

  @override
  String get loginServiceNotConnectedNotice =>
      'Authentication service is not connected yet.';

  @override
  String get loginForgotPasswordNotConnectedNotice =>
      'Password recovery will be available once the authentication service is connected.';

  @override
  String get loginBiometricNotConnectedNotice =>
      'Native biometric authentication will be enabled once connected to an authentication service.';

  @override
  String get loginBiometricReason =>
      'Verify with fingerprint to access Remas Land';

  @override
  String get loginBiometricUnavailableNotice =>
      'Biometric authentication is not supported or unavailable on this device.';

  @override
  String get loginBiometricNotEnrolledNotice =>
      'No fingerprint is enrolled on this device.';

  @override
  String get loginBiometricCanceledNotice =>
      'Biometric authentication was canceled.';

  @override
  String get loginBiometricFailedNotice =>
      'Biometric verification failed. Please try again.';

  @override
  String get loginBiometricNoSessionNotice =>
      'Biometric verification succeeded, but no securely stored session is linked yet. Please sign in with email and password.';

  @override
  String get dashboardGreeting => 'Good Morning,';

  @override
  String get dashboardUserName => 'Abdullatif Salah';

  @override
  String get dashboardUserInitials => 'AS';

  @override
  String get dashboardRoleLabel => 'Chief Executive Officer';

  @override
  String get dashboardLangToggle => 'عربي';

  @override
  String get dashboardNotificationsTooltip => 'Notifications';

  @override
  String get dashboardNotificationsNotice =>
      'Notifications will appear here once connected to the live service.';

  @override
  String get periodToday => 'Today';

  @override
  String get periodWeek => 'This Week';

  @override
  String get periodMonth => 'This Month';

  @override
  String get periodYear => 'This Year';

  @override
  String get periodCustom => 'Custom';

  @override
  String get kpiRevenue => 'Total Revenue';

  @override
  String get kpiProfit => 'Net Profit';

  @override
  String get kpiOrders => 'Total Orders';

  @override
  String get kpiBranches => 'Total Branches';

  @override
  String get activeBranchesBadge => '+2 Active';

  @override
  String get revTrend => 'Revenue Trend';

  @override
  String get revTrendActual => 'Actual';

  @override
  String get revTrendTarget => 'Target';

  @override
  String get detailedAnalytics => 'Detailed Analytics';

  @override
  String get salesSummary => 'Sales Performance Summary';

  @override
  String get avgOrder => 'Avg. Order';

  @override
  String get collectionRate => 'Collection Rate';

  @override
  String get branchCompareTitle => 'Branch Performance Comparison';

  @override
  String get viewAll => 'View All';

  @override
  String get topBranches => 'Top Performing';

  @override
  String get lowBranches => 'Needs Attention';

  @override
  String get branchRiyadhNorth => 'Cairo — New Cairo';

  @override
  String get branchJeddahCorniche => 'Alexandria — Corniche';

  @override
  String get branchDammamWaterfront => 'Giza — Sheikh Zayed';

  @override
  String get branchMakkahAziziyah => 'Mansoura — Mashaya';

  @override
  String get insightsTitle => 'Key Executive Insights';

  @override
  String get insight1Title => 'Central Region Margin Expansion (+3.1%)';

  @override
  String get insight1Desc =>
      'Supply efficiency in Cairo branches pushed net profit above monthly target.';

  @override
  String get insight2Title => 'Eastern Region Conversion Review';

  @override
  String get insight2Desc =>
      'Giza branch dip (-7.8%) warrants a contract pricing review this week.';

  @override
  String get calcSectionTitle => 'Executive Calculation Tools';

  @override
  String get ratioMargin => 'Net Profit Margin';

  @override
  String get ratioBranchAvg => 'Avg. Branch Revenue';

  @override
  String get ratioRoi => 'Expense Return';

  @override
  String get ratioRunRate => 'Annual Run-Rate';

  @override
  String get calcTabMargin => 'Margin & Profit';

  @override
  String get calcTabVat => 'VAT 15%';

  @override
  String get calcTabBreak => 'Break-Even';

  @override
  String get calcTabGrowth => 'Growth Forecast';

  @override
  String get calcInRevenue => 'Revenue (K)';

  @override
  String get calcInCosts => 'Costs (K)';

  @override
  String get calcResProfit => 'Net Profit';

  @override
  String get calcResMargin => 'Profit Margin';

  @override
  String get calcInBaseAmount => 'Base Amount (K)';

  @override
  String get calcInVatRate => 'VAT Rate %';

  @override
  String get calcResVatAmount => 'VAT Amount';

  @override
  String get calcResTotalVat => 'Total Incl. VAT';

  @override
  String get calcInFixedCosts => 'Fixed Costs (K)';

  @override
  String get calcInUnitMargin => 'Unit Margin';

  @override
  String get calcResBreakOrders => 'Break-Even Orders';

  @override
  String get calcResBreakRev => 'Break-Even Revenue';

  @override
  String get calcInCurrentRev => 'Current Revenue (K)';

  @override
  String get calcInGrowthRate => 'Growth Rate %';

  @override
  String get calcResProjMonthly => 'Projected Monthly';

  @override
  String get calcResProjAnnual => 'Projected Annual';

  @override
  String get sampleDataNote =>
      'Illustrative sample data for design preview only';

  @override
  String get navHome => 'Home';

  @override
  String get navAnalytics => 'Analytics';

  @override
  String get navReports => 'Reports';

  @override
  String get navProfile => 'Profile';

  @override
  String get profilePageTitle => 'Profile & Settings';

  @override
  String get profileRoleLabel => 'Chief Executive Officer';

  @override
  String get profileEditTitle => 'Edit Profile';

  @override
  String get profileEditNameLabel => 'Full Name';

  @override
  String get profileEditRoleLabel => 'Job Title';

  @override
  String get profileEditEmailLabel => 'Email Address';

  @override
  String get profileEditAvatarLabel => 'Avatar Color';

  @override
  String get profileEditSaveBtn => 'Save Changes';

  @override
  String get profileEditCancelBtn => 'Cancel';

  @override
  String get profileEditSavedNotice => 'Profile details updated';

  @override
  String get profilePickPhotoBtn => 'Choose Photo';

  @override
  String get profileViewPhotoBtn => 'View Photo';

  @override
  String get profileDeletePhotoBtn => 'Delete Photo';

  @override
  String get profileSecAccount => 'Account Information';

  @override
  String get profileExecIdLabel => 'Executive ID';

  @override
  String get profileAccessLevelLabel => 'Access Level';

  @override
  String get profileFullAccess => 'Full Access';

  @override
  String get profileSecAppearance => 'Language & Appearance';

  @override
  String get profileLanguage => 'Language';

  @override
  String get profileLanguageArabic => 'العربية';

  @override
  String get profileLanguageEnglish => 'English';

  @override
  String get profileTheme => 'Theme';

  @override
  String get profileThemeLight => 'Light';

  @override
  String get profileThemeDark => 'Dark';

  @override
  String get profileSecNotifications => 'Notification Preferences';

  @override
  String get profileNotifExec => 'Executive Performance Alerts';

  @override
  String get profileNotifBranches => 'Underperforming Branch Alerts';

  @override
  String get profileSecSecurity => 'Security';

  @override
  String get profileBiometric => 'Biometric Lock';

  @override
  String get profileChangePassword => 'Change Password';

  @override
  String get profileChangePasswordNotice =>
      'Password change will be available once the authentication service is connected.';

  @override
  String get profileLogout => 'Sign Out';

  @override
  String get analyticsPageTitle => 'Sales Analytics';

  @override
  String get analyticsTabSales => 'Sales';

  @override
  String get analyticsTabBranches => 'Branches';

  @override
  String get analyticsTabProducts => 'Products';

  @override
  String get analyticsTabCustomers => 'Customers';

  @override
  String get analyticsTabFinancial => 'Financial';

  @override
  String get analyticsTabTargets => 'Targets';

  @override
  String get analyticsTabCompare => 'Compare';

  @override
  String get analyticsFilterBranchAll => 'All Branches';

  @override
  String get analyticsKpiRev => 'Revenue';

  @override
  String get analyticsKpiOrders => 'Orders';

  @override
  String get analyticsKpiAov => 'Avg. Order';

  @override
  String get analyticsSalesTrendTitle => 'Sales Trends Over Time';

  @override
  String get analyticsWeekly => 'Weekly';

  @override
  String get analyticsRevGrowthTitle => 'Cumulative Revenue Growth';

  @override
  String get analyticsSalesBarTitle => 'Sales Comparison by Channel';

  @override
  String get analyticsPaymentDonutTitle => 'Payment Methods & Distribution';

  @override
  String get analyticsPmMada => 'Mada';

  @override
  String get analyticsPmCard => 'Credit Card';

  @override
  String get analyticsPmTransfer => 'Bank Transfer';

  @override
  String get analyticsPmCash => 'Cash';

  @override
  String get analyticsSampleNote =>
      'Illustrative sample data for design preview only';

  @override
  String get branchAnalyticsPageTitle => 'Branch Analytics';

  @override
  String get branchRankedTitle => 'Branch Performance Ranking';

  @override
  String get branchTop5 => 'Top 5';

  @override
  String get branchRank1 => '1. Cairo — New Cairo';

  @override
  String get branchRank2 => '2. Alexandria — Corniche';

  @override
  String get branchRank3 => '3. Giza — Sheikh Zayed';

  @override
  String get branchRank4 => '4. Cairo — Nasr City';

  @override
  String get branchRank5 => '5. Mansoura — Mashaya';

  @override
  String get branchActualTargetTitle => 'Actual vs. Target';

  @override
  String get branchActualLabel => 'Actual';

  @override
  String get branchTargetLabel => 'Target';

  @override
  String get branchContribTitle => 'Regional Revenue Contribution';

  @override
  String get regionCentral => 'Central';

  @override
  String get regionWestern => 'Western';

  @override
  String get regionEastern => 'Eastern';

  @override
  String get branchHeatmapTitle => 'Branch Performance Heatmap';

  @override
  String get heatmapRev => 'Rev';

  @override
  String get heatmapMargin => 'Margin';

  @override
  String get heatmapOrders => 'Orders';

  @override
  String get heatmapTarget => 'Target';

  @override
  String get heatmapRiyadh => 'Cairo';

  @override
  String get heatmapJeddah => 'Alexandria';

  @override
  String get heatmapDammam => 'Giza';

  @override
  String get productAnalyticsPageTitle => 'Product Analytics';

  @override
  String get productTopBottomTitle => 'Top & Bottom Selling Products';

  @override
  String get productName1 => 'Residential Package A';

  @override
  String get productName2 => 'Commercial Units B';

  @override
  String get productName3 => 'Admin Offices D';

  @override
  String get productCatDonutTitle => 'Category Distribution';

  @override
  String get productCatRes => 'Residential';

  @override
  String get productCatCom => 'Commercial';

  @override
  String get productCatOff => 'Office';

  @override
  String get productTreemapTitle => 'Product Contribution Treemap';

  @override
  String get productTrendTitle => 'Category Sales Trends';

  @override
  String get customerAnalyticsPageTitle => 'Customer Analytics';

  @override
  String get customerNewRetTitle => 'New vs. Returning Customers';

  @override
  String get customerReturning => 'Returning';

  @override
  String get customerNew => 'New';

  @override
  String get customerSegTitle => 'Customer Segmentation';

  @override
  String get customerSegVip => 'VIP Tier';

  @override
  String get customerSegRegular => 'Regular';

  @override
  String get customerSegOccasional => 'Occasional';

  @override
  String get customerFunnelTitle => 'Acquisition Funnel';

  @override
  String get customerFunnelInquiries => 'Inquiries';

  @override
  String get customerFunnelQualified => 'Qualified Leads';

  @override
  String get customerFunnelConverted => 'Converted Orders';

  @override
  String get customerRetentionTitle => 'Retention & Growth Trend';

  @override
  String get financialAnalyticsPageTitle => 'Financial Analytics';

  @override
  String get financialGrossProfit => 'Gross Profit';

  @override
  String get financialNetProfit => 'Net Profit';

  @override
  String get financialOpMargin => 'Op. Margin';

  @override
  String get financialRevExpTitle => 'Revenue vs. Expenses';

  @override
  String get financialRevLabel => 'Revenue';

  @override
  String get financialExpLabel => 'Expenses';

  @override
  String get financialWaterfallTitle => 'Financial Breakdown Waterfall';

  @override
  String get financialCashFlowTitle => 'Cash Flow Trends';

  @override
  String get targetsAnalyticsPageTitle => 'Performance & Targets';

  @override
  String get targetsGaugeTitle => 'Annual Target Achievement';

  @override
  String get targetsOnTrack => 'On Track';

  @override
  String get targetsMilestonesTitle => 'Progress & Status Indicators';

  @override
  String get targetsRevenueMilestone => 'Revenue Target';

  @override
  String get targetsNetProfitMilestone => 'Net Profit Target';

  @override
  String get targetsBranchExpansionMilestone => 'New Branch Expansion';

  @override
  String get comparisonsPageTitle => 'Comparisons';

  @override
  String get comparisonsMomLabel => 'Month-over-Month';

  @override
  String get comparisonsYoyLabel => 'Year-over-Year';

  @override
  String get comparisonsYoyChartTitle => 'Quarterly YoY Comparison';

  @override
  String get comparisonsBenchmarksTitle => 'Branch & Product Benchmarks';

  @override
  String get comparisonsRow1 => 'New Cairo vs. Alexandria';

  @override
  String get comparisonsRow2 => 'Residential A vs. Commercial B';

  @override
  String get reportsPageTitle => 'Reports Center';

  @override
  String get reportsLangToggle => 'AR';

  @override
  String get reportsSearchHint => 'Search reports by name or category...';

  @override
  String get reportsDateAll => 'All Periods';

  @override
  String get reportsDateMonth => 'This Month';

  @override
  String get reportsDateQuarter => 'Q4 2026';

  @override
  String get reportsDateYear => 'FY 2026';

  @override
  String get reportsCategoriesTitle => 'Report Categories';

  @override
  String get reportsCatAll => 'All';

  @override
  String get reportsCatSales => 'Sales Reports';

  @override
  String get reportsCatBranches => 'Branch Performance Reports';

  @override
  String get reportsCatFinancial => 'Financial Reports';

  @override
  String get reportsCatProducts => 'Product Reports';

  @override
  String get reportsCatCustomers => 'Customer Reports';

  @override
  String get reportsCatExecutive => 'Executive Summary Reports';

  @override
  String get reportsRecentTitle => 'Recently Generated Reports';

  @override
  String get reportsCountZero => '0 reports';

  @override
  String get reportsCountSingle => '1 report';

  @override
  String reportsCountMany(int count) {
    return '$count reports';
  }

  @override
  String get rep1Title => 'Monthly Executive Performance Summary';

  @override
  String get rep1Period => 'Nov 2026';

  @override
  String get rep2Title => 'Monthly Financial & P&L Statement';

  @override
  String get rep2Period => 'Nov 2026';

  @override
  String get rep3Title => 'Branch Performance vs Targets Comparison';

  @override
  String get rep3Period => 'Q4 2026';

  @override
  String get rep4Title => 'Sales & Payment Channels Breakdown';

  @override
  String get rep4Period => 'Nov 2026';

  @override
  String get rep5Title => 'Top Selling Categories & Products Report';

  @override
  String get rep5Period => 'Q4 2026';

  @override
  String get rep6Title => 'Customer Growth & Retention Report';

  @override
  String get rep6Period => 'FY 2026';

  @override
  String get reportsEmptyTitle => 'No Matching Reports';

  @override
  String get reportsEmptyDesc =>
      'No reports match your current search query or selected date range.';

  @override
  String get reportsResetBtn => 'Reset Filters';

  @override
  String get reportsToastDownload => 'Preparing report file for download...';

  @override
  String get reportsToastShare => 'Executive report share link copied';

  @override
  String get reportDetailsTitle => 'Report Details';

  @override
  String get reportStatusApproved => 'Approved';

  @override
  String get reportDetailDesc =>
      'Comprehensive review of company revenue, net profit, and branch efficiency against Board-approved targets.';

  @override
  String get reportPeriodLabel => 'Reporting Period';

  @override
  String get reportPeriodNov2026 => 'November 2026';

  @override
  String get reportGenDateLabel => 'Generation Date';

  @override
  String get reportKpiMarginLabel => 'Profit Margin';

  @override
  String get reportKpiTargetAchLabel => 'Target Achievement';

  @override
  String get reportKpiTargetAchNote => 'Above Plan';

  @override
  String get reportWeeklyChartTitle => 'Weekly Revenue: Actual vs Target';

  @override
  String get reportTableTitle => 'Regional Performance Breakdown';

  @override
  String get reportColRegion => 'Region';

  @override
  String get reportColRev => 'Revenue';

  @override
  String get reportColAch => 'Target %';

  @override
  String get reportRegionMakkah => 'Mansoura';

  @override
  String get reportFindingsTitle => 'Key Executive Findings';

  @override
  String get reportFinding1 =>
      'Cairo region exceeded monthly target by 12% driven by higher average order value.';

  @override
  String get reportFinding2 =>
      'Net profit margin improved by 1.1 percentage points through operating cost discipline.';

  @override
  String get reportFinding3 =>
      'South Giza branch fell to 78% of target and requires weekly supply review.';

  @override
  String get reportExportPdf => 'Export PDF';

  @override
  String get reportExportExcel => 'Export Excel';

  @override
  String get reportShareButton => 'Share Report';

  @override
  String get reportToastPdf => 'PDF report prepared for export';

  @override
  String get reportToastExcel => 'Excel workbook prepared for export';

  @override
  String get reportToastShare => 'Report share link copied';

  @override
  String get notifPageTitle => 'Notifications Center';

  @override
  String get notifMarkAllRead => 'Mark all as read';

  @override
  String get notifPrefsLink => 'Notification Preferences';

  @override
  String get notifCatAll => 'All';

  @override
  String get notifCatImportant => 'Important';

  @override
  String get notifCatFinancial => 'Financial';

  @override
  String get notifCatSales => 'Sales';

  @override
  String get notifCatBranches => 'Branches';

  @override
  String get notifCatSystem => 'System';

  @override
  String get notifPrioHigh => 'High Priority';

  @override
  String get notifPrioAlert => 'Performance Alert';

  @override
  String get notif1Title => 'Monthly Sales Target Achieved';

  @override
  String get notif1Desc =>
      'New Cairo branch achieved 108% of its monthly sales target ahead of schedule.';

  @override
  String get notif1Time => 'Today · 09:40 AM';

  @override
  String get notif2Title => 'Company Revenue Increased';

  @override
  String get notif2Desc =>
      'Total revenue increased by 14.2% compared with the previous period to EGP 4.82M.';

  @override
  String get notif2Time => 'Today · 08:15 AM';

  @override
  String get notif3Title => 'Branch Below Expected Performance';

  @override
  String get notif3Desc =>
      'South Giza branch is at 78% of its monthly target and requires executive review.';

  @override
  String get notif3Time => 'Yesterday · 04:20 PM';

  @override
  String get notif4Title => 'New Monthly Financial Report Available';

  @override
  String get notif4Desc =>
      'The November 2026 monthly financial report is now ready to preview and export.';

  @override
  String get notif4Time => '2026-12-01 · 10:00 AM';

  @override
  String get notifViewReport => 'View Report';

  @override
  String get notif5Title => 'Daily Order Milestone Reached';

  @override
  String get notif5Desc =>
      '1,240 completed orders were recorded over the past 24 hours across all branches.';

  @override
  String get notif5Time => '2026-11-30 · 06:10 PM';

  @override
  String get notif6Title => 'Analytics Data Synchronized';

  @override
  String get notif6Desc =>
      'Executive performance records were successfully synchronized and verified.';

  @override
  String get notif6Time => '2026-11-29 · 02:00 AM';

  @override
  String get notifEmptyTitle => 'No Notifications';

  @override
  String get notifEmptyDesc =>
      'There are currently no notifications in this category.';

  @override
  String get sectionComingSoon =>
      'This screen will be implemented in the next stage.';
}
