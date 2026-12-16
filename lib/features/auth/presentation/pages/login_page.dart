import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/localization/locale_controller.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/features/auth/data/repositories/in_memory_auth_session_repository.dart';
import 'package:remas_land_executive_insights/features/auth/data/services/local_auth_biometric_service.dart';
import 'package:remas_land_executive_insights/features/auth/domain/entities/biometric_auth_result.dart';
import 'package:remas_land_executive_insights/features/auth/domain/repositories/auth_session_repository.dart';
import 'package:remas_land_executive_insights/features/auth/presentation/widgets/login_brand_hero.dart';
import 'package:remas_land_executive_insights/features/auth/presentation/widgets/login_credentials_step.dart';
import 'package:remas_land_executive_insights/routing/route_names.dart';
import 'package:remas_land_executive_insights/themes/app_colors.dart';
import 'package:remas_land_executive_insights/themes/theme_controller.dart';

/// Official Executive Login Screen for Remas Land Executive Insights.
class LoginPage extends StatefulWidget {
  const LoginPage({
    required this.localeController,
    required this.themeController,
    super.key,
    this.biometricService,
    this.sessionRepository,
  });

  final LocaleController localeController;
  final ThemeController themeController;
  final BiometricAuthService? biometricService;
  final AuthSessionRepository? sessionRepository;

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _obscurePassword = true;
  bool _trustDevice = false;
  bool _isAuthenticatingBiometric = false;

  late final BiometricAuthService _biometricService;
  late final AuthSessionRepository _sessionRepository;

  @override
  void initState() {
    super.initState();
    _biometricService = widget.biometricService ?? LocalAuthBiometricService();
    _sessionRepository =
        widget.sessionRepository ?? const InMemoryAuthSessionRepository();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _showNotice(String message) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.deepNavyDark,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(999),
        ),
        margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        duration: const Duration(seconds: 3),
        content: Text(
          message,
          textAlign: TextAlign.center,
          style: context.textTheme.labelMedium?.copyWith(
            color: AppColors.white,
          ),
        ),
      ),
    );
  }

  void _handleSignIn() {
    final isValid = _formKey.currentState?.validate() ?? false;
    if (!isValid) {
      return;
    }
    FocusScope.of(context).unfocus();
    Navigator.of(context).pushReplacementNamed(RouteNames.dashboard);
  }

  Future<void> _handleBiometricLogin() async {
    if (_isAuthenticatingBiometric) {
      return;
    }
    final l10n = context.l10n;
    setState(() => _isAuthenticatingBiometric = true);
    try {
      final result = await _biometricService.authenticate(
        localizedReason: l10n.loginBiometricReason,
      );
      if (!mounted) {
        return;
      }

      switch (result.status) {
        case BiometricAuthStatus.success:
          final hasSession = await _sessionRepository.hasStoredSession();
          final biometricEnabled =
              await _sessionRepository.isBiometricUnlockEnabled();
          if (!mounted) {
            return;
          }
          if (hasSession && biometricEnabled) {
            Navigator.of(context).pushReplacementNamed(RouteNames.dashboard);
          } else {
            _showNotice(l10n.loginBiometricNoSessionNotice);
          }
        case BiometricAuthStatus.canceled:
          _showNotice(l10n.loginBiometricCanceledNotice);
        case BiometricAuthStatus.notEnrolled:
          _showNotice(l10n.loginBiometricNotEnrolledNotice);
        case BiometricAuthStatus.unavailable:
          _showNotice(l10n.loginBiometricUnavailableNotice);
        case BiometricAuthStatus.failed:
        case BiometricAuthStatus.error:
          _showNotice(l10n.loginBiometricFailedNotice);
      }
    } finally {
      if (mounted) {
        setState(() => _isAuthenticatingBiometric = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final semantic = context.semanticColors;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final isDark = context.theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: context.theme.scaffoldBackgroundColor,
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 448),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const LoginBrandHero(),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                            child: Transform.translate(
                              offset: const Offset(0, -32),
                              child: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(24),
                                decoration: BoxDecoration(
                                  color: colorScheme.surface,
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: semantic.border.withValues(
                                      alpha: isDark ? 1.0 : 0.85,
                                    ),
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppColors.deepNavyDark.withValues(
                                        alpha: isDark ? 0.35 : 0.10,
                                      ),
                                      blurRadius: 36,
                                      spreadRadius: -8,
                                      offset: const Offset(0, 14),
                                    ),
                                    BoxShadow(
                                      color: AppColors.deepNavyDark.withValues(
                                        alpha: isDark ? 0.20 : 0.04,
                                      ),
                                      blurRadius: 12,
                                      spreadRadius: -2,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: LoginCredentialsStep(
                                  key: const ValueKey('step_creds'),
                                  formKey: _formKey,
                                  emailController: _emailController,
                                  passwordController: _passwordController,
                                  obscurePassword: _obscurePassword,
                                  trustDevice: _trustDevice,
                                  onTogglePasswordVisibility: () {
                                    setState(() {
                                      _obscurePassword = !_obscurePassword;
                                    });
                                  },
                                  onToggleTrustDevice: (value) {
                                    setState(() {
                                      _trustDevice = value;
                                    });
                                  },
                                  onForgotPassword: () => _showNotice(
                                    l10n.loginForgotPasswordNotConnectedNotice,
                                  ),
                                  onContinueTo2fa: _handleSignIn,
                                  onBiometricPressed: _handleBiometricLogin,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SafeArea(
                        top: false,
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(24, 0, 24, 20),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                l10n.loginFooterLine1,
                                textAlign: TextAlign.center,
                                style: textTheme.bodySmall?.copyWith(
                                  fontSize: 11,
                                  color: semantic.textSecondary,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                l10n.loginFooterLine2,
                                textAlign: TextAlign.center,
                                style: textTheme.bodySmall?.copyWith(
                                  fontSize: 11,
                                  color: semantic.textSecondary,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  TextButton.icon(
                                    key: const Key('login_language_toggle_btn'),
                                    onPressed:
                                        widget.localeController.toggleLocale,
                                    icon: Icon(
                                      Icons.language_rounded,
                                      size: 16,
                                      color: semantic.textSecondary,
                                    ),
                                    label: Text(
                                      l10n.switchLanguage,
                                      style: textTheme.labelSmall?.copyWith(
                                        color: semantic.textSecondary,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  IconButton(
                                    key: const Key('login_theme_toggle_btn'),
                                    tooltip: l10n.switchTheme,
                                    iconSize: 18,
                                    color: semantic.textSecondary,
                                    icon: Icon(
                                      isDark
                                          ? Icons.light_mode_outlined
                                          : Icons.dark_mode_outlined,
                                    ),
                                    onPressed: () =>
                                        widget.themeController.toggleThemeMode(
                                      MediaQuery.platformBrightnessOf(context),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
