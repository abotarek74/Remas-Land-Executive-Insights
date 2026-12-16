// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'ريماس لاند للرؤى التنفيذية';

  @override
  String get appReadyMessage => 'تم تهيئة هيكل التطبيق بنجاح.';

  @override
  String get switchLanguage => 'English';

  @override
  String get switchTheme => 'تبديل المظهر';

  @override
  String get routeNotFound => 'الصفحة غير موجودة';

  @override
  String get loginSecurityBadge => 'بوابة الدخول • 2FA';

  @override
  String get loginPortalLabel => 'بوابة الإدارة العليا';

  @override
  String get loginBrandName => 'ريماس لاند';

  @override
  String get loginBrandTagline => 'منصة التقارير والتحليلات التنفيذية المعتمدة';

  @override
  String get loginHeading => 'تسجيل الدخول التنفيذي';

  @override
  String get loginSubheading => 'أدخل بيانات حسابك للوصول إلى لوحة المؤشرات';

  @override
  String get loginEmailLabel => 'البريد الإلكتروني التنفيذي';

  @override
  String get loginEmailHint => 'name@remasland.eg';

  @override
  String get loginEmailRequiredError => 'يرجى إدخال البريد الإلكتروني التنفيذي';

  @override
  String get loginEmailInvalidError => 'يرجى إدخال بريد إلكتروني صحيح';

  @override
  String get loginPasswordLabel => 'كلمة المرور';

  @override
  String get loginPasswordHint => 'أدخل كلمة المرور';

  @override
  String get loginPasswordRequiredError => 'يرجى إدخال كلمة المرور';

  @override
  String get loginForgotPassword => 'نسيت كلمة المرور؟';

  @override
  String get loginShowPassword => 'إظهار كلمة المرور';

  @override
  String get loginHidePassword => 'إخفاء كلمة المرور';

  @override
  String get loginTrustDevice => 'الوثوق بهذا الجهاز لمدة 30 يوماً';

  @override
  String get loginContinueTo2fa => 'متابعة للتحقق الثنائي';

  @override
  String get loginOrQuickAccess => 'أو الدخول السريع';

  @override
  String get loginBiometricButton => 'الدخول بالبصمة';

  @override
  String get login2faHeading => 'التحقق الثنائي (2FA)';

  @override
  String get login2faSubheading => 'أدخل رمز التحقق المكون من 6 أرقام';

  @override
  String get login2faBackToCredentials => 'تعديل';

  @override
  String get login2faVerifyButton => 'تأكيد والدخول للوحة التحكم';

  @override
  String get login2faIncompleteError =>
      'يرجى إدخال رمز التحقق المكون من 6 أرقام';

  @override
  String get loginFooterLine1 => 'مخصصة لمجلس إدارة ريماس لاند فقط';

  @override
  String get loginFooterLine2 => 'بإشراف إدارة أمن المعلومات والحوكمة';

  @override
  String get loginServiceNotConnectedNotice => 'خدمة المصادقة غير متصلة بعد.';

  @override
  String get loginForgotPasswordNotConnectedNotice =>
      'ستتوفر استعادة كلمة المرور عند ربط خدمة المصادقة.';

  @override
  String get loginBiometricNotConnectedNotice =>
      'سيتم تفعيل الدخول بالبصمة عند ربط خدمة المصادقة.';

  @override
  String get loginBiometricReason =>
      'تحقق ببصمة الإصبع للوصول إلى منصة ريماس لاند';

  @override
  String get loginBiometricUnavailableNotice =>
      'المصادقة البيومترية غير مدعومة أو غير متاحة على هذا الجهاز.';

  @override
  String get loginBiometricNotEnrolledNotice =>
      'لا توجد بصمة إصبع مسجلة على هذا الجهاز.';

  @override
  String get loginBiometricCanceledNotice => 'تم إلغاء التحقق البيومتري.';

  @override
  String get loginBiometricFailedNotice =>
      'تعذر التحقق من البصمة. يرجى المحاولة مرة أخرى.';

  @override
  String get loginBiometricNoSessionNotice =>
      'تم التحقق البيومتري بنجاح، ولكن لا توجد جلسة مصادقة مخزنة بأمان لربطها بعد. يرجى تسجيل الدخول بالبريد الإلكتروني وكلمة المرور.';

  @override
  String get dashboardGreeting => 'صباح الخير،';

  @override
  String get dashboardUserName => 'عبداللطيف صلاح';

  @override
  String get dashboardUserInitials => 'AS';

  @override
  String get dashboardRoleLabel => 'الرئيس التنفيذي';

  @override
  String get dashboardLangToggle => 'EN';

  @override
  String get dashboardNotificationsTooltip => 'الإشعارات';

  @override
  String get dashboardNotificationsNotice =>
      'ستظهر الإشعارات هنا عند ربط الخدمة الفعلية.';

  @override
  String get periodToday => 'اليوم';

  @override
  String get periodWeek => 'هذا الأسبوع';

  @override
  String get periodMonth => 'هذا الشهر';

  @override
  String get periodYear => 'هذا العام';

  @override
  String get periodCustom => 'مخصص';

  @override
  String get kpiRevenue => 'إجمالي الإيرادات';

  @override
  String get kpiProfit => 'صافي الربح';

  @override
  String get kpiOrders => 'إجمالي الطلبات';

  @override
  String get kpiBranches => 'إجمالي الفروع';

  @override
  String get activeBranchesBadge => '+2 نشط';

  @override
  String get revTrend => 'اتجاه الإيرادات';

  @override
  String get revTrendActual => 'الفعلي';

  @override
  String get revTrendTarget => 'المستهدف';

  @override
  String get detailedAnalytics => 'التحليلات التفصيلية';

  @override
  String get salesSummary => 'ملخص أداء المبيعات';

  @override
  String get avgOrder => 'متوسط الطلب';

  @override
  String get collectionRate => 'نسبة التحصيل';

  @override
  String get branchCompareTitle => 'مقارنة أداء الفروع';

  @override
  String get viewAll => 'عرض الكل';

  @override
  String get topBranches => 'الأعلى أداءً';

  @override
  String get lowBranches => 'تحتاج متابعة';

  @override
  String get branchRiyadhNorth => 'القاهرة — التجمع الخامس';

  @override
  String get branchJeddahCorniche => 'الإسكندرية — الكورنيش';

  @override
  String get branchDammamWaterfront => 'الجيزة — الشيخ زايد';

  @override
  String get branchMakkahAziziyah => 'المنصورة — المشاية';

  @override
  String get insightsTitle => 'أبرز الرؤى التنفيذية';

  @override
  String get insight1Title => 'نمو هامش الربح في المنطقة الوسطى (+3.1%)';

  @override
  String get insight1Desc =>
      'تحسنت كفاءة التوريد في فروع القاهرة، مما رفع صافي الربح فوق المستهدف الشهري.';

  @override
  String get insight2Title => 'مراجعة معدل التحويل في المنطقة الشرقية';

  @override
  String get insight2Desc =>
      'تراجع أداء فرع الجيزة بنسبة 7.8% يتطلب مراجعة تسعير العقود هذا الأسبوع.';

  @override
  String get calcSectionTitle => 'الأدوات الحسابية التنفيذية';

  @override
  String get ratioMargin => 'هامش صافي الربح';

  @override
  String get ratioBranchAvg => 'متوسط إيراد الفرع';

  @override
  String get ratioRoi => 'العائد على المصروفات';

  @override
  String get ratioRunRate => 'التقدير السنوي';

  @override
  String get calcTabMargin => 'الهامش والربح';

  @override
  String get calcTabVat => 'الضريبة 15%';

  @override
  String get calcTabBreak => 'نقطة التعادل';

  @override
  String get calcTabGrowth => 'توقع النمو';

  @override
  String get calcInRevenue => 'الإيرادات (ألف)';

  @override
  String get calcInCosts => 'التكاليف (ألف)';

  @override
  String get calcResProfit => 'صافي الربح';

  @override
  String get calcResMargin => 'نسبة الهامش';

  @override
  String get calcInBaseAmount => 'المبلغ الأساسي (ألف)';

  @override
  String get calcInVatRate => 'نسبة الضريبة %';

  @override
  String get calcResVatAmount => 'قيمة الضريبة';

  @override
  String get calcResTotalVat => 'الإجمالي شامل الضريبة';

  @override
  String get calcInFixedCosts => 'التكاليف الثابتة (ألف)';

  @override
  String get calcInUnitMargin => 'ربح الطلب الواحد';

  @override
  String get calcResBreakOrders => 'طلبات التعادل';

  @override
  String get calcResBreakRev => 'إيراد التعادل';

  @override
  String get calcInCurrentRev => 'الإيراد الحالي (ألف)';

  @override
  String get calcInGrowthRate => 'نسبة النمو %';

  @override
  String get calcResProjMonthly => 'الإيراد الشهري المتوقع';

  @override
  String get calcResProjAnnual => 'الإيراد السنوي المتوقع';

  @override
  String get sampleDataNote =>
      'الأرقام المعروضة بيانات توضيحية لأغراض التصميم فقط';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navAnalytics => 'التحليلات';

  @override
  String get navReports => 'التقارير';

  @override
  String get navProfile => 'الملف';

  @override
  String get profilePageTitle => 'الملف الشخصي والإعدادات';

  @override
  String get profileRoleLabel => 'الرئيس التنفيذي';

  @override
  String get profileEditTitle => 'تعديل الملف الشخصي';

  @override
  String get profileEditNameLabel => 'الاسم الكامل';

  @override
  String get profileEditRoleLabel => 'المسمى الوظيفي';

  @override
  String get profileEditEmailLabel => 'البريد الإلكتروني';

  @override
  String get profileEditAvatarLabel => 'لون الصورة الرمزية';

  @override
  String get profileEditSaveBtn => 'حفظ التغييرات';

  @override
  String get profileEditCancelBtn => 'إلغاء';

  @override
  String get profileEditSavedNotice => 'تم تحديث بيانات الملف الشخصي';

  @override
  String get profilePickPhotoBtn => 'اختيار صورة';

  @override
  String get profileViewPhotoBtn => 'عرض الصورة';

  @override
  String get profileDeletePhotoBtn => 'حذف الصورة';

  @override
  String get profileSecAccount => 'معلومات الحساب';

  @override
  String get profileExecIdLabel => 'الرقم التنفيذي';

  @override
  String get profileAccessLevelLabel => 'صلاحيات الوصول';

  @override
  String get profileFullAccess => 'وصول كامل';

  @override
  String get profileSecAppearance => 'اللغة والمظهر';

  @override
  String get profileLanguage => 'اللغة';

  @override
  String get profileLanguageArabic => 'العربية';

  @override
  String get profileLanguageEnglish => 'English';

  @override
  String get profileTheme => 'المظهر';

  @override
  String get profileThemeLight => 'فاتح';

  @override
  String get profileThemeDark => 'داكن';

  @override
  String get profileSecNotifications => 'تفضيلات الإشعارات';

  @override
  String get profileNotifExec => 'تنبيهات الأداء التنفيذي';

  @override
  String get profileNotifBranches => 'تنبيهات الفروع دون المستهدف';

  @override
  String get profileSecSecurity => 'الأمان';

  @override
  String get profileBiometric => 'القفل البيومتري';

  @override
  String get profileChangePassword => 'تغيير كلمة المرور';

  @override
  String get profileChangePasswordNotice =>
      'ستتوفر ميزة تغيير كلمة المرور عند ربط خدمة المصادقة.';

  @override
  String get profileLogout => 'تسجيل الخروج';

  @override
  String get analyticsPageTitle => 'تحليلات المبيعات';

  @override
  String get analyticsTabSales => 'المبيعات';

  @override
  String get analyticsTabBranches => 'الفروع';

  @override
  String get analyticsTabProducts => 'المنتجات';

  @override
  String get analyticsTabCustomers => 'العملاء';

  @override
  String get analyticsTabFinancial => 'المالية';

  @override
  String get analyticsTabTargets => 'الأهداف';

  @override
  String get analyticsTabCompare => 'المقارنات';

  @override
  String get analyticsFilterBranchAll => 'جميع الفروع';

  @override
  String get analyticsKpiRev => 'الإيرادات';

  @override
  String get analyticsKpiOrders => 'الطلبات';

  @override
  String get analyticsKpiAov => 'متوسط الطلب';

  @override
  String get analyticsSalesTrendTitle => 'اتجاه المبيعات عبر الزمن';

  @override
  String get analyticsWeekly => 'أسبوعي';

  @override
  String get analyticsRevGrowthTitle => 'نمو الإيرادات التراكمي';

  @override
  String get analyticsSalesBarTitle => 'مقارنة المبيعات حسب القناة';

  @override
  String get analyticsPaymentDonutTitle => 'توزيع وسائل الدفع والمبيعات';

  @override
  String get analyticsPmMada => 'مدى';

  @override
  String get analyticsPmCard => 'بطاقات ائتمان';

  @override
  String get analyticsPmTransfer => 'تحويل بنكي';

  @override
  String get analyticsPmCash => 'نقدي';

  @override
  String get analyticsSampleNote => 'بيانات توضيحية لأغراض التصميم فقط';

  @override
  String get branchAnalyticsPageTitle => 'تحليلات الفروع';

  @override
  String get branchRankedTitle => 'ترتيب الفروع حسب الإيرادات';

  @override
  String get branchTop5 => 'أعلى 5';

  @override
  String get branchRank1 => '1. القاهرة — التجمع الخامس';

  @override
  String get branchRank2 => '2. الإسكندرية — الكورنيش';

  @override
  String get branchRank3 => '3. الجيزة — الشيخ زايد';

  @override
  String get branchRank4 => '4. القاهرة — مدينة نصر';

  @override
  String get branchRank5 => '5. المنصورة — المشاية';

  @override
  String get branchActualTargetTitle => 'الفعلي مقابل المستهدف';

  @override
  String get branchActualLabel => 'الفعلي';

  @override
  String get branchTargetLabel => 'المستهدف';

  @override
  String get branchContribTitle => 'مساهمة المناطق في الإيرادات';

  @override
  String get regionCentral => 'الوسطى';

  @override
  String get regionWestern => 'الغربية';

  @override
  String get regionEastern => 'الشرقية';

  @override
  String get branchHeatmapTitle => 'خريطة حرارة أداء الفروع';

  @override
  String get heatmapRev => 'إيراد';

  @override
  String get heatmapMargin => 'هامش';

  @override
  String get heatmapOrders => 'طلبات';

  @override
  String get heatmapTarget => 'هدف';

  @override
  String get heatmapRiyadh => 'القاهرة';

  @override
  String get heatmapJeddah => 'الإسكندرية';

  @override
  String get heatmapDammam => 'الجيزة';

  @override
  String get productAnalyticsPageTitle => 'تحليلات المنتجات';

  @override
  String get productTopBottomTitle => 'الأعلى والأقل مبيعاً';

  @override
  String get productName1 => 'باقة التطوير السكني A';

  @override
  String get productName2 => 'وحدات تجارية — الفئة B';

  @override
  String get productName3 => 'مكاتب إدارية — الفئة D';

  @override
  String get productCatDonutTitle => 'توزيع المبيعات حسب الفئة';

  @override
  String get productCatRes => 'سكني';

  @override
  String get productCatCom => 'تجاري';

  @override
  String get productCatOff => 'إداري';

  @override
  String get productTreemapTitle => 'خريطة مساهمة المنتجات (Treemap)';

  @override
  String get productTrendTitle => 'اتجاه مبيعات الفئات';

  @override
  String get customerAnalyticsPageTitle => 'تحليلات العملاء';

  @override
  String get customerNewRetTitle => 'العملاء الجدد مقابل العائدون';

  @override
  String get customerReturning => 'عملاء عائدون';

  @override
  String get customerNew => 'عملاء جدد';

  @override
  String get customerSegTitle => 'شرائح العملاء';

  @override
  String get customerSegVip => 'كبار الشخصيات (VIP)';

  @override
  String get customerSegRegular => 'عملاء منتظمون';

  @override
  String get customerSegOccasional => 'موسميون';

  @override
  String get customerFunnelTitle => 'مسار اكتساب العملاء (Funnel)';

  @override
  String get customerFunnelInquiries => 'الاستفسارات';

  @override
  String get customerFunnelQualified => 'عملاء مؤهلون';

  @override
  String get customerFunnelConverted => 'إتمام الطلب';

  @override
  String get customerRetentionTitle => 'معدل الاحتفاظ والنمو';

  @override
  String get financialAnalyticsPageTitle => 'التحليلات المالية';

  @override
  String get financialGrossProfit => 'إجمالي الربح';

  @override
  String get financialNetProfit => 'صافي الربح';

  @override
  String get financialOpMargin => 'هامش التشغيل';

  @override
  String get financialRevExpTitle => 'الإيرادات مقابل المصروفات';

  @override
  String get financialRevLabel => 'إيراد';

  @override
  String get financialExpLabel => 'مصروف';

  @override
  String get financialWaterfallTitle => 'التحليل المالي المتدرج (Waterfall)';

  @override
  String get financialCashFlowTitle => 'اتجاه التدفقات النقدية';

  @override
  String get targetsAnalyticsPageTitle => 'الأداء والأهداف';

  @override
  String get targetsGaugeTitle => 'تحقيق المستهدف السنوي';

  @override
  String get targetsOnTrack => 'على المسار';

  @override
  String get targetsMilestonesTitle => 'مؤشرات التقدم والوضع الحالي';

  @override
  String get targetsRevenueMilestone => 'مستهدف الإيرادات';

  @override
  String get targetsNetProfitMilestone => 'مستهدف صافي الربح';

  @override
  String get targetsBranchExpansionMilestone => 'توسع الفروع الجديدة';

  @override
  String get comparisonsPageTitle => 'المقارنات التحليلية';

  @override
  String get comparisonsMomLabel => 'مقارنة شهرية (MoM)';

  @override
  String get comparisonsYoyLabel => 'مقارنة سنوية (YoY)';

  @override
  String get comparisonsYoyChartTitle => 'المقارنة السنوية للأرباع (YoY)';

  @override
  String get comparisonsBenchmarksTitle => 'مقارنة الفروع والمنتجات الرئيسية';

  @override
  String get comparisonsRow1 => 'القاهرة التجمع vs الإسكندرية';

  @override
  String get comparisonsRow2 => 'السكني A vs التجاري B';

  @override
  String get reportsPageTitle => 'مركز التقارير';

  @override
  String get reportsLangToggle => 'EN';

  @override
  String get reportsSearchHint => 'ابحث عن تقرير بالاسم أو الفئة...';

  @override
  String get reportsDateAll => 'كل الفترات';

  @override
  String get reportsDateMonth => 'هذا الشهر';

  @override
  String get reportsDateQuarter => 'الربع الرابع';

  @override
  String get reportsDateYear => '2026';

  @override
  String get reportsCategoriesTitle => 'فئات التقارير';

  @override
  String get reportsCatAll => 'الكل';

  @override
  String get reportsCatSales => 'تقارير المبيعات';

  @override
  String get reportsCatBranches => 'تقارير أداء الفروع';

  @override
  String get reportsCatFinancial => 'التقارير المالية';

  @override
  String get reportsCatProducts => 'تقارير المنتجات';

  @override
  String get reportsCatCustomers => 'تقارير العملاء';

  @override
  String get reportsCatExecutive => 'التقارير التنفيذية الملخصة';

  @override
  String get reportsRecentTitle => 'التقارير الصادرة حديثاً';

  @override
  String get reportsCountZero => '0 تقارير';

  @override
  String get reportsCountSingle => 'تقرير واحد';

  @override
  String reportsCountMany(int count) {
    return '$count تقارير';
  }

  @override
  String get rep1Title => 'الملخص التنفيذي الشهري للأداء العام';

  @override
  String get rep1Period => 'نوفمبر 2026';

  @override
  String get rep2Title => 'التقرير المالي الشهري والأرباح والخسائر';

  @override
  String get rep2Period => 'نوفمبر 2026';

  @override
  String get rep3Title => 'مقارنة أداء الفروع والمستهدفات';

  @override
  String get rep3Period => 'الربع الرابع 2026';

  @override
  String get rep4Title => 'تقرير المبيعات وطرق الدفع';

  @override
  String get rep4Period => 'نوفمبر 2026';

  @override
  String get rep5Title => 'أعلى الفئات والمنتجات مبيعاً';

  @override
  String get rep5Period => 'الربع الرابع 2026';

  @override
  String get rep6Title => 'تقرير نمو العملاء ومعدل الاحتفاظ';

  @override
  String get rep6Period => 'العام المالي 2026';

  @override
  String get reportsEmptyTitle => 'لا توجد تقارير مطابقة';

  @override
  String get reportsEmptyDesc =>
      'لم يتم العثور على تقارير مطابقة لمعايير البحث أو الفترة المحددة.';

  @override
  String get reportsResetBtn => 'إعادة ضبط الفلاتر';

  @override
  String get reportsToastDownload => 'جاري تجهيز التقرير للتحميل...';

  @override
  String get reportsToastShare => 'تم نسخ رابط مشاركة التقرير التنفيذي';

  @override
  String get reportDetailsTitle => 'معاينة التقرير';

  @override
  String get reportStatusApproved => 'معتمد';

  @override
  String get reportDetailDesc =>
      'تحليل شامل لإيرادات الشركة، صافي الأرباح، وكفاءة الفروع مقارنة بالمستهدفات المعتمدة لمجلس الإدارة.';

  @override
  String get reportPeriodLabel => 'فترة التقرير';

  @override
  String get reportPeriodNov2026 => 'نوفمبر 2026';

  @override
  String get reportGenDateLabel => 'تاريخ الإصدار';

  @override
  String get reportKpiMarginLabel => 'هامش الربح';

  @override
  String get reportKpiTargetAchLabel => 'تحقيق المستهدف';

  @override
  String get reportKpiTargetAchNote => 'أعلى من الخطة';

  @override
  String get reportWeeklyChartTitle =>
      'الإيراد الفعلي مقابل المستهدف (أسبوعياً)';

  @override
  String get reportTableTitle => 'تفصيل الأداء حسب المنطقة';

  @override
  String get reportColRegion => 'المنطقة';

  @override
  String get reportColRev => 'الإيرادات';

  @override
  String get reportColAch => 'التحقيق';

  @override
  String get reportRegionMakkah => 'المنصورة';

  @override
  String get reportFindingsTitle => 'ملخص النتائج الرئيسية';

  @override
  String get reportFinding1 =>
      'تفوق قطاع القاهرة بنسبة 12% عن المستهدف الشهري مدفوعاً بارتفاع متوسط قيمة الطلب.';

  @override
  String get reportFinding2 =>
      'تحسن هامش الربح الصافي بمقدار 1.1 نقطة مئوية نتيجة ضبط المصروفات التشغيلية.';

  @override
  String get reportFinding3 =>
      'تراجع فرع جنوب الجيزة إلى 78% من المستهدف ويتطلب مراجعة خطة التوريد الأسبوعية.';

  @override
  String get reportExportPdf => 'تصدير PDF';

  @override
  String get reportExportExcel => 'تصدير Excel';

  @override
  String get reportShareButton => 'مشاركة التقرير مع الإدارة';

  @override
  String get reportToastPdf => 'تم تجهيز ملف PDF للتصدير';

  @override
  String get reportToastExcel => 'تم تجهيز جدول Excel للتصدير';

  @override
  String get reportToastShare => 'تم نسخ رابط مشاركة التقرير';

  @override
  String get notifPageTitle => 'مركز الإشعارات';

  @override
  String get notifMarkAllRead => 'تحديد الكل كمقروء';

  @override
  String get notifPrefsLink => 'تفضيلات الإشعارات';

  @override
  String get notifCatAll => 'الكل';

  @override
  String get notifCatImportant => 'مهم';

  @override
  String get notifCatFinancial => 'مالي';

  @override
  String get notifCatSales => 'المبيعات';

  @override
  String get notifCatBranches => 'الفروع';

  @override
  String get notifCatSystem => 'النظام';

  @override
  String get notifPrioHigh => 'أولوية عالية';

  @override
  String get notifPrioAlert => 'تنبيه أداء';

  @override
  String get notif1Title => 'تحقيق مستهدف المبيعات الشهري';

  @override
  String get notif1Desc =>
      'حقق فرع التجمع الخامس نسبة 108% من مستهدف المبيعات الشهري قبل نهاية الشهر.';

  @override
  String get notif1Time => 'اليوم · 09:40 ص';

  @override
  String get notif2Title => 'ارتفاع إيرادات الشركة';

  @override
  String get notif2Desc =>
      'ارتفعت إجمالي الإيرادات بنسبة 14.2% مقارنة بالفترة السابقة لتصل إلى 4.82M ج.م.';

  @override
  String get notif2Time => 'اليوم · 08:15 ص';

  @override
  String get notif3Title => 'فرع دون الأداء المتوقع';

  @override
  String get notif3Desc =>
      'أداء فرع جنوب الجيزة عند 78% من المستهدف الشهري ويحتاج إلى متابعة تنفيذية.';

  @override
  String get notif3Time => 'أمس · 04:20 م';

  @override
  String get notif4Title => 'توفر التقرير المالي الشهري';

  @override
  String get notif4Desc =>
      'أصبح التقرير المالي الشهري لشهر نوفمبر 2026 متاحاً للمعاينة والتصدير في مركز التقارير.';

  @override
  String get notif4Time => '2026-12-01 · 10:00 ص';

  @override
  String get notifViewReport => 'عرض التقرير';

  @override
  String get notif5Title => 'ذروة الطلبات اليومية';

  @override
  String get notif5Desc =>
      'تم تسجيل 1,240 طلب مكتمل خلال الـ 24 ساعة الماضية عبر كافة الفروع.';

  @override
  String get notif5Time => '2026-11-30 · 06:10 م';

  @override
  String get notif6Title => 'تحديث بيانات التحليلات';

  @override
  String get notif6Desc =>
      'تمت مزامنة بيانات الأداء التنفيذي بنجاح والتحقق من دقة السجلات.';

  @override
  String get notif6Time => '2026-11-29 · 02:00 ص';

  @override
  String get notifEmptyTitle => 'لا توجد إشعارات';

  @override
  String get notifEmptyDesc => 'لا توجد إشعارات في هذا التصنيف حالياً.';

  @override
  String get sectionComingSoon => 'سيتم إضافة هذه الشاشة في المرحلة القادمة.';
}
