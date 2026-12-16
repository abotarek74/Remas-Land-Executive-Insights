import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Remas Land Executive Insights'**
  String get appTitle;

  /// No description provided for @appReadyMessage.
  ///
  /// In en, this message translates to:
  /// **'Application shell initialized.'**
  String get appReadyMessage;

  /// No description provided for @switchLanguage.
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get switchLanguage;

  /// No description provided for @switchTheme.
  ///
  /// In en, this message translates to:
  /// **'Toggle Theme'**
  String get switchTheme;

  /// No description provided for @routeNotFound.
  ///
  /// In en, this message translates to:
  /// **'Route not found'**
  String get routeNotFound;

  /// No description provided for @loginSecurityBadge.
  ///
  /// In en, this message translates to:
  /// **'Executive Access • 2FA'**
  String get loginSecurityBadge;

  /// No description provided for @loginPortalLabel.
  ///
  /// In en, this message translates to:
  /// **'Executive Management Portal'**
  String get loginPortalLabel;

  /// No description provided for @loginBrandName.
  ///
  /// In en, this message translates to:
  /// **'Remas Land'**
  String get loginBrandName;

  /// No description provided for @loginBrandTagline.
  ///
  /// In en, this message translates to:
  /// **'Certified Executive Reporting & Analytics Platform'**
  String get loginBrandTagline;

  /// No description provided for @loginHeading.
  ///
  /// In en, this message translates to:
  /// **'Executive Sign In'**
  String get loginHeading;

  /// No description provided for @loginSubheading.
  ///
  /// In en, this message translates to:
  /// **'Enter your account credentials to access the KPI dashboard'**
  String get loginSubheading;

  /// No description provided for @loginEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'Executive Email'**
  String get loginEmailLabel;

  /// No description provided for @loginEmailHint.
  ///
  /// In en, this message translates to:
  /// **'name@remasland.eg'**
  String get loginEmailHint;

  /// No description provided for @loginEmailRequiredError.
  ///
  /// In en, this message translates to:
  /// **'Please enter your executive email'**
  String get loginEmailRequiredError;

  /// No description provided for @loginEmailInvalidError.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email address'**
  String get loginEmailInvalidError;

  /// No description provided for @loginPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get loginPasswordLabel;

  /// No description provided for @loginPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get loginPasswordHint;

  /// No description provided for @loginPasswordRequiredError.
  ///
  /// In en, this message translates to:
  /// **'Please enter your password'**
  String get loginPasswordRequiredError;

  /// No description provided for @loginForgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get loginForgotPassword;

  /// No description provided for @loginShowPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get loginShowPassword;

  /// No description provided for @loginHidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get loginHidePassword;

  /// No description provided for @loginTrustDevice.
  ///
  /// In en, this message translates to:
  /// **'Trust this device for 30 days'**
  String get loginTrustDevice;

  /// No description provided for @loginContinueTo2fa.
  ///
  /// In en, this message translates to:
  /// **'Continue to Two-Factor Verification'**
  String get loginContinueTo2fa;

  /// No description provided for @loginOrQuickAccess.
  ///
  /// In en, this message translates to:
  /// **'Or quick sign-in'**
  String get loginOrQuickAccess;

  /// No description provided for @loginBiometricButton.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Fingerprint'**
  String get loginBiometricButton;

  /// No description provided for @login2faHeading.
  ///
  /// In en, this message translates to:
  /// **'Two-Factor Verification (2FA)'**
  String get login2faHeading;

  /// No description provided for @login2faSubheading.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit verification code from your authenticator'**
  String get login2faSubheading;

  /// No description provided for @login2faBackToCredentials.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get login2faBackToCredentials;

  /// No description provided for @login2faVerifyButton.
  ///
  /// In en, this message translates to:
  /// **'Verify & Sign In to Dashboard'**
  String get login2faVerifyButton;

  /// No description provided for @login2faIncompleteError.
  ///
  /// In en, this message translates to:
  /// **'Please enter all 6 verification digits'**
  String get login2faIncompleteError;

  /// No description provided for @loginFooterLine1.
  ///
  /// In en, this message translates to:
  /// **'Dedicated to the Remas Land Executive Board only'**
  String get loginFooterLine1;

  /// No description provided for @loginFooterLine2.
  ///
  /// In en, this message translates to:
  /// **'Supervised by Information Security & Governance'**
  String get loginFooterLine2;

  /// No description provided for @loginServiceNotConnectedNotice.
  ///
  /// In en, this message translates to:
  /// **'Authentication service is not connected yet.'**
  String get loginServiceNotConnectedNotice;

  /// No description provided for @loginForgotPasswordNotConnectedNotice.
  ///
  /// In en, this message translates to:
  /// **'Password recovery will be available once the authentication service is connected.'**
  String get loginForgotPasswordNotConnectedNotice;

  /// No description provided for @loginBiometricNotConnectedNotice.
  ///
  /// In en, this message translates to:
  /// **'Native biometric authentication will be enabled once connected to an authentication service.'**
  String get loginBiometricNotConnectedNotice;

  /// No description provided for @loginBiometricReason.
  ///
  /// In en, this message translates to:
  /// **'Verify with fingerprint to access Remas Land'**
  String get loginBiometricReason;

  /// No description provided for @loginBiometricUnavailableNotice.
  ///
  /// In en, this message translates to:
  /// **'Biometric authentication is not supported or unavailable on this device.'**
  String get loginBiometricUnavailableNotice;

  /// No description provided for @loginBiometricNotEnrolledNotice.
  ///
  /// In en, this message translates to:
  /// **'No fingerprint is enrolled on this device.'**
  String get loginBiometricNotEnrolledNotice;

  /// No description provided for @loginBiometricCanceledNotice.
  ///
  /// In en, this message translates to:
  /// **'Biometric authentication was canceled.'**
  String get loginBiometricCanceledNotice;

  /// No description provided for @loginBiometricFailedNotice.
  ///
  /// In en, this message translates to:
  /// **'Biometric verification failed. Please try again.'**
  String get loginBiometricFailedNotice;

  /// No description provided for @loginBiometricNoSessionNotice.
  ///
  /// In en, this message translates to:
  /// **'Biometric verification succeeded, but no securely stored session is linked yet. Please sign in with email and password.'**
  String get loginBiometricNoSessionNotice;

  /// No description provided for @dashboardGreeting.
  ///
  /// In en, this message translates to:
  /// **'Good Morning,'**
  String get dashboardGreeting;

  /// No description provided for @dashboardUserName.
  ///
  /// In en, this message translates to:
  /// **'Abdullatif Salah'**
  String get dashboardUserName;

  /// No description provided for @dashboardUserInitials.
  ///
  /// In en, this message translates to:
  /// **'AS'**
  String get dashboardUserInitials;

  /// No description provided for @dashboardRoleLabel.
  ///
  /// In en, this message translates to:
  /// **'Chief Executive Officer'**
  String get dashboardRoleLabel;

  /// No description provided for @dashboardLangToggle.
  ///
  /// In en, this message translates to:
  /// **'عربي'**
  String get dashboardLangToggle;

  /// No description provided for @dashboardNotificationsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get dashboardNotificationsTooltip;

  /// No description provided for @dashboardNotificationsNotice.
  ///
  /// In en, this message translates to:
  /// **'Notifications will appear here once connected to the live service.'**
  String get dashboardNotificationsNotice;

  /// No description provided for @periodToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get periodToday;

  /// No description provided for @periodWeek.
  ///
  /// In en, this message translates to:
  /// **'This Week'**
  String get periodWeek;

  /// No description provided for @periodMonth.
  ///
  /// In en, this message translates to:
  /// **'This Month'**
  String get periodMonth;

  /// No description provided for @periodYear.
  ///
  /// In en, this message translates to:
  /// **'This Year'**
  String get periodYear;

  /// No description provided for @periodCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get periodCustom;

  /// No description provided for @kpiRevenue.
  ///
  /// In en, this message translates to:
  /// **'Total Revenue'**
  String get kpiRevenue;

  /// No description provided for @kpiProfit.
  ///
  /// In en, this message translates to:
  /// **'Net Profit'**
  String get kpiProfit;

  /// No description provided for @kpiOrders.
  ///
  /// In en, this message translates to:
  /// **'Total Orders'**
  String get kpiOrders;

  /// No description provided for @kpiBranches.
  ///
  /// In en, this message translates to:
  /// **'Total Branches'**
  String get kpiBranches;

  /// No description provided for @activeBranchesBadge.
  ///
  /// In en, this message translates to:
  /// **'+2 Active'**
  String get activeBranchesBadge;

  /// No description provided for @revTrend.
  ///
  /// In en, this message translates to:
  /// **'Revenue Trend'**
  String get revTrend;

  /// No description provided for @revTrendActual.
  ///
  /// In en, this message translates to:
  /// **'Actual'**
  String get revTrendActual;

  /// No description provided for @revTrendTarget.
  ///
  /// In en, this message translates to:
  /// **'Target'**
  String get revTrendTarget;

  /// No description provided for @detailedAnalytics.
  ///
  /// In en, this message translates to:
  /// **'Detailed Analytics'**
  String get detailedAnalytics;

  /// No description provided for @salesSummary.
  ///
  /// In en, this message translates to:
  /// **'Sales Performance Summary'**
  String get salesSummary;

  /// No description provided for @avgOrder.
  ///
  /// In en, this message translates to:
  /// **'Avg. Order'**
  String get avgOrder;

  /// No description provided for @collectionRate.
  ///
  /// In en, this message translates to:
  /// **'Collection Rate'**
  String get collectionRate;

  /// No description provided for @branchCompareTitle.
  ///
  /// In en, this message translates to:
  /// **'Branch Performance Comparison'**
  String get branchCompareTitle;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'View All'**
  String get viewAll;

  /// No description provided for @topBranches.
  ///
  /// In en, this message translates to:
  /// **'Top Performing'**
  String get topBranches;

  /// No description provided for @lowBranches.
  ///
  /// In en, this message translates to:
  /// **'Needs Attention'**
  String get lowBranches;

  /// No description provided for @branchRiyadhNorth.
  ///
  /// In en, this message translates to:
  /// **'Cairo — New Cairo'**
  String get branchRiyadhNorth;

  /// No description provided for @branchJeddahCorniche.
  ///
  /// In en, this message translates to:
  /// **'Alexandria — Corniche'**
  String get branchJeddahCorniche;

  /// No description provided for @branchDammamWaterfront.
  ///
  /// In en, this message translates to:
  /// **'Giza — Sheikh Zayed'**
  String get branchDammamWaterfront;

  /// No description provided for @branchMakkahAziziyah.
  ///
  /// In en, this message translates to:
  /// **'Mansoura — Mashaya'**
  String get branchMakkahAziziyah;

  /// No description provided for @insightsTitle.
  ///
  /// In en, this message translates to:
  /// **'Key Executive Insights'**
  String get insightsTitle;

  /// No description provided for @insight1Title.
  ///
  /// In en, this message translates to:
  /// **'Central Region Margin Expansion (+3.1%)'**
  String get insight1Title;

  /// No description provided for @insight1Desc.
  ///
  /// In en, this message translates to:
  /// **'Supply efficiency in Cairo branches pushed net profit above monthly target.'**
  String get insight1Desc;

  /// No description provided for @insight2Title.
  ///
  /// In en, this message translates to:
  /// **'Eastern Region Conversion Review'**
  String get insight2Title;

  /// No description provided for @insight2Desc.
  ///
  /// In en, this message translates to:
  /// **'Giza branch dip (-7.8%) warrants a contract pricing review this week.'**
  String get insight2Desc;

  /// No description provided for @calcSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Executive Calculation Tools'**
  String get calcSectionTitle;

  /// No description provided for @ratioMargin.
  ///
  /// In en, this message translates to:
  /// **'Net Profit Margin'**
  String get ratioMargin;

  /// No description provided for @ratioBranchAvg.
  ///
  /// In en, this message translates to:
  /// **'Avg. Branch Revenue'**
  String get ratioBranchAvg;

  /// No description provided for @ratioRoi.
  ///
  /// In en, this message translates to:
  /// **'Expense Return'**
  String get ratioRoi;

  /// No description provided for @ratioRunRate.
  ///
  /// In en, this message translates to:
  /// **'Annual Run-Rate'**
  String get ratioRunRate;

  /// No description provided for @calcTabMargin.
  ///
  /// In en, this message translates to:
  /// **'Margin & Profit'**
  String get calcTabMargin;

  /// No description provided for @calcTabVat.
  ///
  /// In en, this message translates to:
  /// **'VAT 15%'**
  String get calcTabVat;

  /// No description provided for @calcTabBreak.
  ///
  /// In en, this message translates to:
  /// **'Break-Even'**
  String get calcTabBreak;

  /// No description provided for @calcTabGrowth.
  ///
  /// In en, this message translates to:
  /// **'Growth Forecast'**
  String get calcTabGrowth;

  /// No description provided for @calcInRevenue.
  ///
  /// In en, this message translates to:
  /// **'Revenue (K)'**
  String get calcInRevenue;

  /// No description provided for @calcInCosts.
  ///
  /// In en, this message translates to:
  /// **'Costs (K)'**
  String get calcInCosts;

  /// No description provided for @calcResProfit.
  ///
  /// In en, this message translates to:
  /// **'Net Profit'**
  String get calcResProfit;

  /// No description provided for @calcResMargin.
  ///
  /// In en, this message translates to:
  /// **'Profit Margin'**
  String get calcResMargin;

  /// No description provided for @calcInBaseAmount.
  ///
  /// In en, this message translates to:
  /// **'Base Amount (K)'**
  String get calcInBaseAmount;

  /// No description provided for @calcInVatRate.
  ///
  /// In en, this message translates to:
  /// **'VAT Rate %'**
  String get calcInVatRate;

  /// No description provided for @calcResVatAmount.
  ///
  /// In en, this message translates to:
  /// **'VAT Amount'**
  String get calcResVatAmount;

  /// No description provided for @calcResTotalVat.
  ///
  /// In en, this message translates to:
  /// **'Total Incl. VAT'**
  String get calcResTotalVat;

  /// No description provided for @calcInFixedCosts.
  ///
  /// In en, this message translates to:
  /// **'Fixed Costs (K)'**
  String get calcInFixedCosts;

  /// No description provided for @calcInUnitMargin.
  ///
  /// In en, this message translates to:
  /// **'Unit Margin'**
  String get calcInUnitMargin;

  /// No description provided for @calcResBreakOrders.
  ///
  /// In en, this message translates to:
  /// **'Break-Even Orders'**
  String get calcResBreakOrders;

  /// No description provided for @calcResBreakRev.
  ///
  /// In en, this message translates to:
  /// **'Break-Even Revenue'**
  String get calcResBreakRev;

  /// No description provided for @calcInCurrentRev.
  ///
  /// In en, this message translates to:
  /// **'Current Revenue (K)'**
  String get calcInCurrentRev;

  /// No description provided for @calcInGrowthRate.
  ///
  /// In en, this message translates to:
  /// **'Growth Rate %'**
  String get calcInGrowthRate;

  /// No description provided for @calcResProjMonthly.
  ///
  /// In en, this message translates to:
  /// **'Projected Monthly'**
  String get calcResProjMonthly;

  /// No description provided for @calcResProjAnnual.
  ///
  /// In en, this message translates to:
  /// **'Projected Annual'**
  String get calcResProjAnnual;

  /// No description provided for @sampleDataNote.
  ///
  /// In en, this message translates to:
  /// **'Illustrative sample data for design preview only'**
  String get sampleDataNote;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navAnalytics.
  ///
  /// In en, this message translates to:
  /// **'Analytics'**
  String get navAnalytics;

  /// No description provided for @navReports.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get navReports;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @profilePageTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile & Settings'**
  String get profilePageTitle;

  /// No description provided for @profileRoleLabel.
  ///
  /// In en, this message translates to:
  /// **'Chief Executive Officer'**
  String get profileRoleLabel;

  /// No description provided for @profileEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get profileEditTitle;

  /// No description provided for @profileEditNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get profileEditNameLabel;

  /// No description provided for @profileEditRoleLabel.
  ///
  /// In en, this message translates to:
  /// **'Job Title'**
  String get profileEditRoleLabel;

  /// No description provided for @profileEditEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email Address'**
  String get profileEditEmailLabel;

  /// No description provided for @profileEditAvatarLabel.
  ///
  /// In en, this message translates to:
  /// **'Avatar Color'**
  String get profileEditAvatarLabel;

  /// No description provided for @profileEditSaveBtn.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get profileEditSaveBtn;

  /// No description provided for @profileEditCancelBtn.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get profileEditCancelBtn;

  /// No description provided for @profileEditSavedNotice.
  ///
  /// In en, this message translates to:
  /// **'Profile details updated'**
  String get profileEditSavedNotice;

  /// No description provided for @profilePickPhotoBtn.
  ///
  /// In en, this message translates to:
  /// **'Choose Photo'**
  String get profilePickPhotoBtn;

  /// No description provided for @profileViewPhotoBtn.
  ///
  /// In en, this message translates to:
  /// **'View Photo'**
  String get profileViewPhotoBtn;

  /// No description provided for @profileDeletePhotoBtn.
  ///
  /// In en, this message translates to:
  /// **'Delete Photo'**
  String get profileDeletePhotoBtn;

  /// No description provided for @profileSecAccount.
  ///
  /// In en, this message translates to:
  /// **'Account Information'**
  String get profileSecAccount;

  /// No description provided for @profileExecIdLabel.
  ///
  /// In en, this message translates to:
  /// **'Executive ID'**
  String get profileExecIdLabel;

  /// No description provided for @profileAccessLevelLabel.
  ///
  /// In en, this message translates to:
  /// **'Access Level'**
  String get profileAccessLevelLabel;

  /// No description provided for @profileFullAccess.
  ///
  /// In en, this message translates to:
  /// **'Full Access'**
  String get profileFullAccess;

  /// No description provided for @profileSecAppearance.
  ///
  /// In en, this message translates to:
  /// **'Language & Appearance'**
  String get profileSecAppearance;

  /// No description provided for @profileLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get profileLanguage;

  /// No description provided for @profileLanguageArabic.
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get profileLanguageArabic;

  /// No description provided for @profileLanguageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get profileLanguageEnglish;

  /// No description provided for @profileTheme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get profileTheme;

  /// No description provided for @profileThemeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get profileThemeLight;

  /// No description provided for @profileThemeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get profileThemeDark;

  /// No description provided for @profileSecNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notification Preferences'**
  String get profileSecNotifications;

  /// No description provided for @profileNotifExec.
  ///
  /// In en, this message translates to:
  /// **'Executive Performance Alerts'**
  String get profileNotifExec;

  /// No description provided for @profileNotifBranches.
  ///
  /// In en, this message translates to:
  /// **'Underperforming Branch Alerts'**
  String get profileNotifBranches;

  /// No description provided for @profileSecSecurity.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get profileSecSecurity;

  /// No description provided for @profileBiometric.
  ///
  /// In en, this message translates to:
  /// **'Biometric Lock'**
  String get profileBiometric;

  /// No description provided for @profileChangePassword.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get profileChangePassword;

  /// No description provided for @profileChangePasswordNotice.
  ///
  /// In en, this message translates to:
  /// **'Password change will be available once the authentication service is connected.'**
  String get profileChangePasswordNotice;

  /// No description provided for @profileLogout.
  ///
  /// In en, this message translates to:
  /// **'Sign Out'**
  String get profileLogout;

  /// No description provided for @analyticsPageTitle.
  ///
  /// In en, this message translates to:
  /// **'Sales Analytics'**
  String get analyticsPageTitle;

  /// No description provided for @analyticsTabSales.
  ///
  /// In en, this message translates to:
  /// **'Sales'**
  String get analyticsTabSales;

  /// No description provided for @analyticsTabBranches.
  ///
  /// In en, this message translates to:
  /// **'Branches'**
  String get analyticsTabBranches;

  /// No description provided for @analyticsTabProducts.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get analyticsTabProducts;

  /// No description provided for @analyticsTabCustomers.
  ///
  /// In en, this message translates to:
  /// **'Customers'**
  String get analyticsTabCustomers;

  /// No description provided for @analyticsTabFinancial.
  ///
  /// In en, this message translates to:
  /// **'Financial'**
  String get analyticsTabFinancial;

  /// No description provided for @analyticsTabTargets.
  ///
  /// In en, this message translates to:
  /// **'Targets'**
  String get analyticsTabTargets;

  /// No description provided for @analyticsTabCompare.
  ///
  /// In en, this message translates to:
  /// **'Compare'**
  String get analyticsTabCompare;

  /// No description provided for @analyticsFilterBranchAll.
  ///
  /// In en, this message translates to:
  /// **'All Branches'**
  String get analyticsFilterBranchAll;

  /// No description provided for @analyticsKpiRev.
  ///
  /// In en, this message translates to:
  /// **'Revenue'**
  String get analyticsKpiRev;

  /// No description provided for @analyticsKpiOrders.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get analyticsKpiOrders;

  /// No description provided for @analyticsKpiAov.
  ///
  /// In en, this message translates to:
  /// **'Avg. Order'**
  String get analyticsKpiAov;

  /// No description provided for @analyticsSalesTrendTitle.
  ///
  /// In en, this message translates to:
  /// **'Sales Trends Over Time'**
  String get analyticsSalesTrendTitle;

  /// No description provided for @analyticsWeekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get analyticsWeekly;

  /// No description provided for @analyticsRevGrowthTitle.
  ///
  /// In en, this message translates to:
  /// **'Cumulative Revenue Growth'**
  String get analyticsRevGrowthTitle;

  /// No description provided for @analyticsSalesBarTitle.
  ///
  /// In en, this message translates to:
  /// **'Sales Comparison by Channel'**
  String get analyticsSalesBarTitle;

  /// No description provided for @analyticsPaymentDonutTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment Methods & Distribution'**
  String get analyticsPaymentDonutTitle;

  /// No description provided for @analyticsPmMada.
  ///
  /// In en, this message translates to:
  /// **'Mada'**
  String get analyticsPmMada;

  /// No description provided for @analyticsPmCard.
  ///
  /// In en, this message translates to:
  /// **'Credit Card'**
  String get analyticsPmCard;

  /// No description provided for @analyticsPmTransfer.
  ///
  /// In en, this message translates to:
  /// **'Bank Transfer'**
  String get analyticsPmTransfer;

  /// No description provided for @analyticsPmCash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get analyticsPmCash;

  /// No description provided for @analyticsSampleNote.
  ///
  /// In en, this message translates to:
  /// **'Illustrative sample data for design preview only'**
  String get analyticsSampleNote;

  /// No description provided for @branchAnalyticsPageTitle.
  ///
  /// In en, this message translates to:
  /// **'Branch Analytics'**
  String get branchAnalyticsPageTitle;

  /// No description provided for @branchRankedTitle.
  ///
  /// In en, this message translates to:
  /// **'Branch Performance Ranking'**
  String get branchRankedTitle;

  /// No description provided for @branchTop5.
  ///
  /// In en, this message translates to:
  /// **'Top 5'**
  String get branchTop5;

  /// No description provided for @branchRank1.
  ///
  /// In en, this message translates to:
  /// **'1. Cairo — New Cairo'**
  String get branchRank1;

  /// No description provided for @branchRank2.
  ///
  /// In en, this message translates to:
  /// **'2. Alexandria — Corniche'**
  String get branchRank2;

  /// No description provided for @branchRank3.
  ///
  /// In en, this message translates to:
  /// **'3. Giza — Sheikh Zayed'**
  String get branchRank3;

  /// No description provided for @branchRank4.
  ///
  /// In en, this message translates to:
  /// **'4. Cairo — Nasr City'**
  String get branchRank4;

  /// No description provided for @branchRank5.
  ///
  /// In en, this message translates to:
  /// **'5. Mansoura — Mashaya'**
  String get branchRank5;

  /// No description provided for @branchActualTargetTitle.
  ///
  /// In en, this message translates to:
  /// **'Actual vs. Target'**
  String get branchActualTargetTitle;

  /// No description provided for @branchActualLabel.
  ///
  /// In en, this message translates to:
  /// **'Actual'**
  String get branchActualLabel;

  /// No description provided for @branchTargetLabel.
  ///
  /// In en, this message translates to:
  /// **'Target'**
  String get branchTargetLabel;

  /// No description provided for @branchContribTitle.
  ///
  /// In en, this message translates to:
  /// **'Regional Revenue Contribution'**
  String get branchContribTitle;

  /// No description provided for @regionCentral.
  ///
  /// In en, this message translates to:
  /// **'Central'**
  String get regionCentral;

  /// No description provided for @regionWestern.
  ///
  /// In en, this message translates to:
  /// **'Western'**
  String get regionWestern;

  /// No description provided for @regionEastern.
  ///
  /// In en, this message translates to:
  /// **'Eastern'**
  String get regionEastern;

  /// No description provided for @branchHeatmapTitle.
  ///
  /// In en, this message translates to:
  /// **'Branch Performance Heatmap'**
  String get branchHeatmapTitle;

  /// No description provided for @heatmapRev.
  ///
  /// In en, this message translates to:
  /// **'Rev'**
  String get heatmapRev;

  /// No description provided for @heatmapMargin.
  ///
  /// In en, this message translates to:
  /// **'Margin'**
  String get heatmapMargin;

  /// No description provided for @heatmapOrders.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get heatmapOrders;

  /// No description provided for @heatmapTarget.
  ///
  /// In en, this message translates to:
  /// **'Target'**
  String get heatmapTarget;

  /// No description provided for @heatmapRiyadh.
  ///
  /// In en, this message translates to:
  /// **'Cairo'**
  String get heatmapRiyadh;

  /// No description provided for @heatmapJeddah.
  ///
  /// In en, this message translates to:
  /// **'Alexandria'**
  String get heatmapJeddah;

  /// No description provided for @heatmapDammam.
  ///
  /// In en, this message translates to:
  /// **'Giza'**
  String get heatmapDammam;

  /// No description provided for @productAnalyticsPageTitle.
  ///
  /// In en, this message translates to:
  /// **'Product Analytics'**
  String get productAnalyticsPageTitle;

  /// No description provided for @productTopBottomTitle.
  ///
  /// In en, this message translates to:
  /// **'Top & Bottom Selling Products'**
  String get productTopBottomTitle;

  /// No description provided for @productName1.
  ///
  /// In en, this message translates to:
  /// **'Residential Package A'**
  String get productName1;

  /// No description provided for @productName2.
  ///
  /// In en, this message translates to:
  /// **'Commercial Units B'**
  String get productName2;

  /// No description provided for @productName3.
  ///
  /// In en, this message translates to:
  /// **'Admin Offices D'**
  String get productName3;

  /// No description provided for @productCatDonutTitle.
  ///
  /// In en, this message translates to:
  /// **'Category Distribution'**
  String get productCatDonutTitle;

  /// No description provided for @productCatRes.
  ///
  /// In en, this message translates to:
  /// **'Residential'**
  String get productCatRes;

  /// No description provided for @productCatCom.
  ///
  /// In en, this message translates to:
  /// **'Commercial'**
  String get productCatCom;

  /// No description provided for @productCatOff.
  ///
  /// In en, this message translates to:
  /// **'Office'**
  String get productCatOff;

  /// No description provided for @productTreemapTitle.
  ///
  /// In en, this message translates to:
  /// **'Product Contribution Treemap'**
  String get productTreemapTitle;

  /// No description provided for @productTrendTitle.
  ///
  /// In en, this message translates to:
  /// **'Category Sales Trends'**
  String get productTrendTitle;

  /// No description provided for @customerAnalyticsPageTitle.
  ///
  /// In en, this message translates to:
  /// **'Customer Analytics'**
  String get customerAnalyticsPageTitle;

  /// No description provided for @customerNewRetTitle.
  ///
  /// In en, this message translates to:
  /// **'New vs. Returning Customers'**
  String get customerNewRetTitle;

  /// No description provided for @customerReturning.
  ///
  /// In en, this message translates to:
  /// **'Returning'**
  String get customerReturning;

  /// No description provided for @customerNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get customerNew;

  /// No description provided for @customerSegTitle.
  ///
  /// In en, this message translates to:
  /// **'Customer Segmentation'**
  String get customerSegTitle;

  /// No description provided for @customerSegVip.
  ///
  /// In en, this message translates to:
  /// **'VIP Tier'**
  String get customerSegVip;

  /// No description provided for @customerSegRegular.
  ///
  /// In en, this message translates to:
  /// **'Regular'**
  String get customerSegRegular;

  /// No description provided for @customerSegOccasional.
  ///
  /// In en, this message translates to:
  /// **'Occasional'**
  String get customerSegOccasional;

  /// No description provided for @customerFunnelTitle.
  ///
  /// In en, this message translates to:
  /// **'Acquisition Funnel'**
  String get customerFunnelTitle;

  /// No description provided for @customerFunnelInquiries.
  ///
  /// In en, this message translates to:
  /// **'Inquiries'**
  String get customerFunnelInquiries;

  /// No description provided for @customerFunnelQualified.
  ///
  /// In en, this message translates to:
  /// **'Qualified Leads'**
  String get customerFunnelQualified;

  /// No description provided for @customerFunnelConverted.
  ///
  /// In en, this message translates to:
  /// **'Converted Orders'**
  String get customerFunnelConverted;

  /// No description provided for @customerRetentionTitle.
  ///
  /// In en, this message translates to:
  /// **'Retention & Growth Trend'**
  String get customerRetentionTitle;

  /// No description provided for @financialAnalyticsPageTitle.
  ///
  /// In en, this message translates to:
  /// **'Financial Analytics'**
  String get financialAnalyticsPageTitle;

  /// No description provided for @financialGrossProfit.
  ///
  /// In en, this message translates to:
  /// **'Gross Profit'**
  String get financialGrossProfit;

  /// No description provided for @financialNetProfit.
  ///
  /// In en, this message translates to:
  /// **'Net Profit'**
  String get financialNetProfit;

  /// No description provided for @financialOpMargin.
  ///
  /// In en, this message translates to:
  /// **'Op. Margin'**
  String get financialOpMargin;

  /// No description provided for @financialRevExpTitle.
  ///
  /// In en, this message translates to:
  /// **'Revenue vs. Expenses'**
  String get financialRevExpTitle;

  /// No description provided for @financialRevLabel.
  ///
  /// In en, this message translates to:
  /// **'Revenue'**
  String get financialRevLabel;

  /// No description provided for @financialExpLabel.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get financialExpLabel;

  /// No description provided for @financialWaterfallTitle.
  ///
  /// In en, this message translates to:
  /// **'Financial Breakdown Waterfall'**
  String get financialWaterfallTitle;

  /// No description provided for @financialCashFlowTitle.
  ///
  /// In en, this message translates to:
  /// **'Cash Flow Trends'**
  String get financialCashFlowTitle;

  /// No description provided for @targetsAnalyticsPageTitle.
  ///
  /// In en, this message translates to:
  /// **'Performance & Targets'**
  String get targetsAnalyticsPageTitle;

  /// No description provided for @targetsGaugeTitle.
  ///
  /// In en, this message translates to:
  /// **'Annual Target Achievement'**
  String get targetsGaugeTitle;

  /// No description provided for @targetsOnTrack.
  ///
  /// In en, this message translates to:
  /// **'On Track'**
  String get targetsOnTrack;

  /// No description provided for @targetsMilestonesTitle.
  ///
  /// In en, this message translates to:
  /// **'Progress & Status Indicators'**
  String get targetsMilestonesTitle;

  /// No description provided for @targetsRevenueMilestone.
  ///
  /// In en, this message translates to:
  /// **'Revenue Target'**
  String get targetsRevenueMilestone;

  /// No description provided for @targetsNetProfitMilestone.
  ///
  /// In en, this message translates to:
  /// **'Net Profit Target'**
  String get targetsNetProfitMilestone;

  /// No description provided for @targetsBranchExpansionMilestone.
  ///
  /// In en, this message translates to:
  /// **'New Branch Expansion'**
  String get targetsBranchExpansionMilestone;

  /// No description provided for @comparisonsPageTitle.
  ///
  /// In en, this message translates to:
  /// **'Comparisons'**
  String get comparisonsPageTitle;

  /// No description provided for @comparisonsMomLabel.
  ///
  /// In en, this message translates to:
  /// **'Month-over-Month'**
  String get comparisonsMomLabel;

  /// No description provided for @comparisonsYoyLabel.
  ///
  /// In en, this message translates to:
  /// **'Year-over-Year'**
  String get comparisonsYoyLabel;

  /// No description provided for @comparisonsYoyChartTitle.
  ///
  /// In en, this message translates to:
  /// **'Quarterly YoY Comparison'**
  String get comparisonsYoyChartTitle;

  /// No description provided for @comparisonsBenchmarksTitle.
  ///
  /// In en, this message translates to:
  /// **'Branch & Product Benchmarks'**
  String get comparisonsBenchmarksTitle;

  /// No description provided for @comparisonsRow1.
  ///
  /// In en, this message translates to:
  /// **'New Cairo vs. Alexandria'**
  String get comparisonsRow1;

  /// No description provided for @comparisonsRow2.
  ///
  /// In en, this message translates to:
  /// **'Residential A vs. Commercial B'**
  String get comparisonsRow2;

  /// No description provided for @reportsPageTitle.
  ///
  /// In en, this message translates to:
  /// **'Reports Center'**
  String get reportsPageTitle;

  /// No description provided for @reportsLangToggle.
  ///
  /// In en, this message translates to:
  /// **'AR'**
  String get reportsLangToggle;

  /// No description provided for @reportsSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search reports by name or category...'**
  String get reportsSearchHint;

  /// No description provided for @reportsDateAll.
  ///
  /// In en, this message translates to:
  /// **'All Periods'**
  String get reportsDateAll;

  /// No description provided for @reportsDateMonth.
  ///
  /// In en, this message translates to:
  /// **'This Month'**
  String get reportsDateMonth;

  /// No description provided for @reportsDateQuarter.
  ///
  /// In en, this message translates to:
  /// **'Q4 2026'**
  String get reportsDateQuarter;

  /// No description provided for @reportsDateYear.
  ///
  /// In en, this message translates to:
  /// **'FY 2026'**
  String get reportsDateYear;

  /// No description provided for @reportsCategoriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Report Categories'**
  String get reportsCategoriesTitle;

  /// No description provided for @reportsCatAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get reportsCatAll;

  /// No description provided for @reportsCatSales.
  ///
  /// In en, this message translates to:
  /// **'Sales Reports'**
  String get reportsCatSales;

  /// No description provided for @reportsCatBranches.
  ///
  /// In en, this message translates to:
  /// **'Branch Performance Reports'**
  String get reportsCatBranches;

  /// No description provided for @reportsCatFinancial.
  ///
  /// In en, this message translates to:
  /// **'Financial Reports'**
  String get reportsCatFinancial;

  /// No description provided for @reportsCatProducts.
  ///
  /// In en, this message translates to:
  /// **'Product Reports'**
  String get reportsCatProducts;

  /// No description provided for @reportsCatCustomers.
  ///
  /// In en, this message translates to:
  /// **'Customer Reports'**
  String get reportsCatCustomers;

  /// No description provided for @reportsCatExecutive.
  ///
  /// In en, this message translates to:
  /// **'Executive Summary Reports'**
  String get reportsCatExecutive;

  /// No description provided for @reportsRecentTitle.
  ///
  /// In en, this message translates to:
  /// **'Recently Generated Reports'**
  String get reportsRecentTitle;

  /// No description provided for @reportsCountZero.
  ///
  /// In en, this message translates to:
  /// **'0 reports'**
  String get reportsCountZero;

  /// No description provided for @reportsCountSingle.
  ///
  /// In en, this message translates to:
  /// **'1 report'**
  String get reportsCountSingle;

  /// No description provided for @reportsCountMany.
  ///
  /// In en, this message translates to:
  /// **'{count} reports'**
  String reportsCountMany(int count);

  /// No description provided for @rep1Title.
  ///
  /// In en, this message translates to:
  /// **'Monthly Executive Performance Summary'**
  String get rep1Title;

  /// No description provided for @rep1Period.
  ///
  /// In en, this message translates to:
  /// **'Nov 2026'**
  String get rep1Period;

  /// No description provided for @rep2Title.
  ///
  /// In en, this message translates to:
  /// **'Monthly Financial & P&L Statement'**
  String get rep2Title;

  /// No description provided for @rep2Period.
  ///
  /// In en, this message translates to:
  /// **'Nov 2026'**
  String get rep2Period;

  /// No description provided for @rep3Title.
  ///
  /// In en, this message translates to:
  /// **'Branch Performance vs Targets Comparison'**
  String get rep3Title;

  /// No description provided for @rep3Period.
  ///
  /// In en, this message translates to:
  /// **'Q4 2026'**
  String get rep3Period;

  /// No description provided for @rep4Title.
  ///
  /// In en, this message translates to:
  /// **'Sales & Payment Channels Breakdown'**
  String get rep4Title;

  /// No description provided for @rep4Period.
  ///
  /// In en, this message translates to:
  /// **'Nov 2026'**
  String get rep4Period;

  /// No description provided for @rep5Title.
  ///
  /// In en, this message translates to:
  /// **'Top Selling Categories & Products Report'**
  String get rep5Title;

  /// No description provided for @rep5Period.
  ///
  /// In en, this message translates to:
  /// **'Q4 2026'**
  String get rep5Period;

  /// No description provided for @rep6Title.
  ///
  /// In en, this message translates to:
  /// **'Customer Growth & Retention Report'**
  String get rep6Title;

  /// No description provided for @rep6Period.
  ///
  /// In en, this message translates to:
  /// **'FY 2026'**
  String get rep6Period;

  /// No description provided for @reportsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No Matching Reports'**
  String get reportsEmptyTitle;

  /// No description provided for @reportsEmptyDesc.
  ///
  /// In en, this message translates to:
  /// **'No reports match your current search query or selected date range.'**
  String get reportsEmptyDesc;

  /// No description provided for @reportsResetBtn.
  ///
  /// In en, this message translates to:
  /// **'Reset Filters'**
  String get reportsResetBtn;

  /// No description provided for @reportsToastDownload.
  ///
  /// In en, this message translates to:
  /// **'Preparing report file for download...'**
  String get reportsToastDownload;

  /// No description provided for @reportsToastShare.
  ///
  /// In en, this message translates to:
  /// **'Executive report share link copied'**
  String get reportsToastShare;

  /// No description provided for @reportDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Report Details'**
  String get reportDetailsTitle;

  /// No description provided for @reportStatusApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get reportStatusApproved;

  /// No description provided for @reportDetailDesc.
  ///
  /// In en, this message translates to:
  /// **'Comprehensive review of company revenue, net profit, and branch efficiency against Board-approved targets.'**
  String get reportDetailDesc;

  /// No description provided for @reportPeriodLabel.
  ///
  /// In en, this message translates to:
  /// **'Reporting Period'**
  String get reportPeriodLabel;

  /// No description provided for @reportPeriodNov2026.
  ///
  /// In en, this message translates to:
  /// **'November 2026'**
  String get reportPeriodNov2026;

  /// No description provided for @reportGenDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Generation Date'**
  String get reportGenDateLabel;

  /// No description provided for @reportKpiMarginLabel.
  ///
  /// In en, this message translates to:
  /// **'Profit Margin'**
  String get reportKpiMarginLabel;

  /// No description provided for @reportKpiTargetAchLabel.
  ///
  /// In en, this message translates to:
  /// **'Target Achievement'**
  String get reportKpiTargetAchLabel;

  /// No description provided for @reportKpiTargetAchNote.
  ///
  /// In en, this message translates to:
  /// **'Above Plan'**
  String get reportKpiTargetAchNote;

  /// No description provided for @reportWeeklyChartTitle.
  ///
  /// In en, this message translates to:
  /// **'Weekly Revenue: Actual vs Target'**
  String get reportWeeklyChartTitle;

  /// No description provided for @reportTableTitle.
  ///
  /// In en, this message translates to:
  /// **'Regional Performance Breakdown'**
  String get reportTableTitle;

  /// No description provided for @reportColRegion.
  ///
  /// In en, this message translates to:
  /// **'Region'**
  String get reportColRegion;

  /// No description provided for @reportColRev.
  ///
  /// In en, this message translates to:
  /// **'Revenue'**
  String get reportColRev;

  /// No description provided for @reportColAch.
  ///
  /// In en, this message translates to:
  /// **'Target %'**
  String get reportColAch;

  /// No description provided for @reportRegionMakkah.
  ///
  /// In en, this message translates to:
  /// **'Mansoura'**
  String get reportRegionMakkah;

  /// No description provided for @reportFindingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Key Executive Findings'**
  String get reportFindingsTitle;

  /// No description provided for @reportFinding1.
  ///
  /// In en, this message translates to:
  /// **'Cairo region exceeded monthly target by 12% driven by higher average order value.'**
  String get reportFinding1;

  /// No description provided for @reportFinding2.
  ///
  /// In en, this message translates to:
  /// **'Net profit margin improved by 1.1 percentage points through operating cost discipline.'**
  String get reportFinding2;

  /// No description provided for @reportFinding3.
  ///
  /// In en, this message translates to:
  /// **'South Giza branch fell to 78% of target and requires weekly supply review.'**
  String get reportFinding3;

  /// No description provided for @reportExportPdf.
  ///
  /// In en, this message translates to:
  /// **'Export PDF'**
  String get reportExportPdf;

  /// No description provided for @reportExportExcel.
  ///
  /// In en, this message translates to:
  /// **'Export Excel'**
  String get reportExportExcel;

  /// No description provided for @reportShareButton.
  ///
  /// In en, this message translates to:
  /// **'Share Report'**
  String get reportShareButton;

  /// No description provided for @reportToastPdf.
  ///
  /// In en, this message translates to:
  /// **'PDF report prepared for export'**
  String get reportToastPdf;

  /// No description provided for @reportToastExcel.
  ///
  /// In en, this message translates to:
  /// **'Excel workbook prepared for export'**
  String get reportToastExcel;

  /// No description provided for @reportToastShare.
  ///
  /// In en, this message translates to:
  /// **'Report share link copied'**
  String get reportToastShare;

  /// No description provided for @notifPageTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications Center'**
  String get notifPageTitle;

  /// No description provided for @notifMarkAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all as read'**
  String get notifMarkAllRead;

  /// No description provided for @notifPrefsLink.
  ///
  /// In en, this message translates to:
  /// **'Notification Preferences'**
  String get notifPrefsLink;

  /// No description provided for @notifCatAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get notifCatAll;

  /// No description provided for @notifCatImportant.
  ///
  /// In en, this message translates to:
  /// **'Important'**
  String get notifCatImportant;

  /// No description provided for @notifCatFinancial.
  ///
  /// In en, this message translates to:
  /// **'Financial'**
  String get notifCatFinancial;

  /// No description provided for @notifCatSales.
  ///
  /// In en, this message translates to:
  /// **'Sales'**
  String get notifCatSales;

  /// No description provided for @notifCatBranches.
  ///
  /// In en, this message translates to:
  /// **'Branches'**
  String get notifCatBranches;

  /// No description provided for @notifCatSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get notifCatSystem;

  /// No description provided for @notifPrioHigh.
  ///
  /// In en, this message translates to:
  /// **'High Priority'**
  String get notifPrioHigh;

  /// No description provided for @notifPrioAlert.
  ///
  /// In en, this message translates to:
  /// **'Performance Alert'**
  String get notifPrioAlert;

  /// No description provided for @notif1Title.
  ///
  /// In en, this message translates to:
  /// **'Monthly Sales Target Achieved'**
  String get notif1Title;

  /// No description provided for @notif1Desc.
  ///
  /// In en, this message translates to:
  /// **'New Cairo branch achieved 108% of its monthly sales target ahead of schedule.'**
  String get notif1Desc;

  /// No description provided for @notif1Time.
  ///
  /// In en, this message translates to:
  /// **'Today · 09:40 AM'**
  String get notif1Time;

  /// No description provided for @notif2Title.
  ///
  /// In en, this message translates to:
  /// **'Company Revenue Increased'**
  String get notif2Title;

  /// No description provided for @notif2Desc.
  ///
  /// In en, this message translates to:
  /// **'Total revenue increased by 14.2% compared with the previous period to EGP 4.82M.'**
  String get notif2Desc;

  /// No description provided for @notif2Time.
  ///
  /// In en, this message translates to:
  /// **'Today · 08:15 AM'**
  String get notif2Time;

  /// No description provided for @notif3Title.
  ///
  /// In en, this message translates to:
  /// **'Branch Below Expected Performance'**
  String get notif3Title;

  /// No description provided for @notif3Desc.
  ///
  /// In en, this message translates to:
  /// **'South Giza branch is at 78% of its monthly target and requires executive review.'**
  String get notif3Desc;

  /// No description provided for @notif3Time.
  ///
  /// In en, this message translates to:
  /// **'Yesterday · 04:20 PM'**
  String get notif3Time;

  /// No description provided for @notif4Title.
  ///
  /// In en, this message translates to:
  /// **'New Monthly Financial Report Available'**
  String get notif4Title;

  /// No description provided for @notif4Desc.
  ///
  /// In en, this message translates to:
  /// **'The November 2026 monthly financial report is now ready to preview and export.'**
  String get notif4Desc;

  /// No description provided for @notif4Time.
  ///
  /// In en, this message translates to:
  /// **'2026-12-01 · 10:00 AM'**
  String get notif4Time;

  /// No description provided for @notifViewReport.
  ///
  /// In en, this message translates to:
  /// **'View Report'**
  String get notifViewReport;

  /// No description provided for @notif5Title.
  ///
  /// In en, this message translates to:
  /// **'Daily Order Milestone Reached'**
  String get notif5Title;

  /// No description provided for @notif5Desc.
  ///
  /// In en, this message translates to:
  /// **'1,240 completed orders were recorded over the past 24 hours across all branches.'**
  String get notif5Desc;

  /// No description provided for @notif5Time.
  ///
  /// In en, this message translates to:
  /// **'2026-11-30 · 06:10 PM'**
  String get notif5Time;

  /// No description provided for @notif6Title.
  ///
  /// In en, this message translates to:
  /// **'Analytics Data Synchronized'**
  String get notif6Title;

  /// No description provided for @notif6Desc.
  ///
  /// In en, this message translates to:
  /// **'Executive performance records were successfully synchronized and verified.'**
  String get notif6Desc;

  /// No description provided for @notif6Time.
  ///
  /// In en, this message translates to:
  /// **'2026-11-29 · 02:00 AM'**
  String get notif6Time;

  /// No description provided for @notifEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No Notifications'**
  String get notifEmptyTitle;

  /// No description provided for @notifEmptyDesc.
  ///
  /// In en, this message translates to:
  /// **'There are currently no notifications in this category.'**
  String get notifEmptyDesc;

  /// No description provided for @sectionComingSoon.
  ///
  /// In en, this message translates to:
  /// **'This screen will be implemented in the next stage.'**
  String get sectionComingSoon;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
