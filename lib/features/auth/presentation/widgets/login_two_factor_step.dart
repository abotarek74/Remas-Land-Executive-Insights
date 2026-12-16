import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/features/auth/presentation/widgets/login_otp_input.dart';
import 'package:remas_land_executive_insights/shared/widgets/app_primary_button.dart';
import 'package:remas_land_executive_insights/themes/app_colors.dart';

/// Step 2 of the official Executive Login Screen: 6-digit 2FA verification UI.
class LoginTwoFactorStep extends StatelessWidget {
  const LoginTwoFactorStep({
    required this.otpControllers,
    required this.otpError,
    required this.onOtpChanged,
    required this.onBackToCredentials,
    required this.onVerifyPressed,
    super.key,
  });

  final List<TextEditingController> otpControllers;
  final String? otpError;
  final ValueChanged<String> onOtpChanged;
  final VoidCallback onBackToCredentials;
  final VoidCallback onVerifyPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final semantic = context.semanticColors;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final isDark = context.theme.brightness == Brightness.dark;
    final actionBlue = isDark ? colorScheme.primary : AppColors.royalDark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.login2faHeading,
                    style: textTheme.titleLarge?.copyWith(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    l10n.login2faSubheading,
                    style: textTheme.bodySmall?.copyWith(
                      fontSize: 12,
                      color: semantic.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            TextButton(
              key: const Key('back_to_credentials_btn'),
              onPressed: onBackToCredentials,
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Text(
                l10n.login2faBackToCredentials,
                style: textTheme.labelSmall?.copyWith(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: actionBlue,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        LoginOtpInput(
          controllers: otpControllers,
          hasError: otpError != null,
          onChanged: onOtpChanged,
        ),
        if (otpError != null) ...[
          const SizedBox(height: 8),
          Text(
            otpError!,
            style: textTheme.bodySmall?.copyWith(
              color: semantic.danger,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
        const SizedBox(height: 18),
        AppPrimaryButton(
          key: const Key('verify_2fa_btn'),
          label: l10n.login2faVerifyButton,
          icon: Icons.verified_user_outlined,
          useExecutiveGradient: true,
          borderRadius: 10,
          onPressed: onVerifyPressed,
        ),
      ],
    );
  }
}
