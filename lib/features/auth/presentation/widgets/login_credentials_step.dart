import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/shared/widgets/app_primary_button.dart';
import 'package:remas_land_executive_insights/shared/widgets/app_text_field.dart';
import 'package:remas_land_executive_insights/themes/app_colors.dart';

/// Step 1 of the official Executive Login Screen: credentials, trusted device, and biometric UI.
class LoginCredentialsStep extends StatelessWidget {
  const LoginCredentialsStep({
    required this.formKey,
    required this.emailController,
    required this.passwordController,
    required this.obscurePassword,
    required this.trustDevice,
    required this.onTogglePasswordVisibility,
    required this.onToggleTrustDevice,
    required this.onForgotPassword,
    required this.onContinueTo2fa,
    required this.onBiometricPressed,
    super.key,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final bool obscurePassword;
  final bool trustDevice;
  final VoidCallback onTogglePasswordVisibility;
  final ValueChanged<bool> onToggleTrustDevice;
  final VoidCallback onForgotPassword;
  final VoidCallback onContinueTo2fa;
  final VoidCallback onBiometricPressed;

  static final RegExp _emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final semantic = context.semanticColors;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final isDark = context.theme.brightness == Brightness.dark;
    final mutedFill =
        isDark ? semantic.surfaceElevated : AppColors.surfaceMutedLight;
    final actionBlue = isDark ? colorScheme.primary : AppColors.royalDark;

    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            l10n.loginHeading,
            style: textTheme.titleLarge?.copyWith(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            l10n.loginSubheading,
            style: textTheme.bodySmall?.copyWith(
              fontSize: 12,
              color: semantic.textSecondary,
            ),
          ),
          const SizedBox(height: 18),
          AppTextField(
            key: const Key('login_email_field'),
            controller: emailController,
            labelText: l10n.loginEmailLabel,
            hintText: l10n.loginEmailHint,
            fillColor: mutedFill,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            textDirection: TextDirection.ltr,
            autofillHints: const [AutofillHints.email],
            prefixIcon: Icon(
              Icons.mail_outline_rounded,
              size: 19,
              color: semantic.textSecondary,
            ),
            validator: (value) {
              final trimmed = value?.trim() ?? '';
              if (trimmed.isEmpty) {
                return l10n.loginEmailRequiredError;
              }
              if (!_emailRegex.hasMatch(trimmed)) {
                return l10n.loginEmailInvalidError;
              }
              return null;
            },
          ),
          const SizedBox(height: 16),
          AppTextField(
            key: const Key('login_password_field'),
            controller: passwordController,
            labelText: l10n.loginPasswordLabel,
            hintText: l10n.loginPasswordHint,
            fillColor: mutedFill,
            obscureText: obscurePassword,
            textInputAction: TextInputAction.done,
            autofillHints: const [AutofillHints.password],
            labelTrailing: TextButton(
              onPressed: onForgotPassword,
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Text(
                l10n.loginForgotPassword,
                style: textTheme.labelSmall?.copyWith(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: actionBlue,
                ),
              ),
            ),
            prefixIcon: Icon(
              Icons.lock_outline_rounded,
              size: 19,
              color: semantic.textSecondary,
            ),
            suffixIcon: IconButton(
              key: const Key('toggle_password_visibility_btn'),
              onPressed: onTogglePasswordVisibility,
              tooltip: obscurePassword
                  ? l10n.loginShowPassword
                  : l10n.loginHidePassword,
              icon: Icon(
                obscurePassword
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
                size: 19,
                color: semantic.textSecondary,
              ),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return l10n.loginPasswordRequiredError;
              }
              return null;
            },
            onFieldSubmitted: (_) => onContinueTo2fa(),
          ),
          const SizedBox(height: 16),
          _TrustedDeviceToggleRow(
            label: l10n.loginTrustDevice,
            value: trustDevice,
            fillColor: mutedFill.withValues(alpha: isDark ? 0.9 : 0.85),
            borderColor: semantic.border,
            activeColor: actionBlue,
            onChanged: onToggleTrustDevice,
          ),
          const SizedBox(height: 16),
          AppPrimaryButton(
            key: const Key('continue_2fa_btn'),
            label: l10n.loginHeading,
            trailingIcon: context.isRtl
                ? Icons.arrow_back_rounded
                : Icons.arrow_forward_rounded,
            useExecutiveGradient: true,
            borderRadius: 10,
            onPressed: onContinueTo2fa,
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(child: Divider(color: semantic.border)),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  l10n.loginOrQuickAccess,
                  style: textTheme.labelSmall?.copyWith(
                    fontSize: 11,
                    color: semantic.textSecondary,
                  ),
                ),
              ),
              Expanded(child: Divider(color: semantic.border)),
            ],
          ),
          const SizedBox(height: 16),
          OutlinedButton(
            key: const Key('biometric_login_btn'),
            onPressed: onBiometricPressed,
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(double.infinity, 44),
              backgroundColor: mutedFill,
              foregroundColor: colorScheme.onSurface,
              side: BorderSide(color: semantic.border),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.fingerprint_rounded,
                  size: 20,
                  color: actionBlue,
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    l10n.loginBiometricButton,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.labelLarge?.copyWith(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: colorScheme.onSurface,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TrustedDeviceToggleRow extends StatelessWidget {
  const _TrustedDeviceToggleRow({
    required this.label,
    required this.value,
    required this.fillColor,
    required this.borderColor,
    required this.activeColor,
    required this.onChanged,
  });

  final String label;
  final bool value;
  final Color fillColor;
  final Color borderColor;
  final Color activeColor;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final semantic = context.semanticColors;

    return Semantics(
      checked: value,
      label: label,
      child: Material(
        color: fillColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(color: borderColor),
        ),
        child: InkWell(
          key: const Key('trusted_device_checkbox'),
          borderRadius: BorderRadius.circular(10),
          onTap: () => onChanged(!value),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    label,
                    style: context.textTheme.bodySmall?.copyWith(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: semantic.textSecondary,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  width: 40,
                  height: 20,
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(999),
                    color: value ? activeColor : borderColor,
                  ),
                  child: AnimatedAlign(
                    duration: const Duration(milliseconds: 180),
                    curve: Curves.easeOut,
                    alignment: value
                        ? AlignmentDirectional.centerEnd
                        : AlignmentDirectional.centerStart,
                    child: Container(
                      width: 16,
                      height: 16,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
