import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:remas_land_executive_insights/core/utils/extensions.dart';
import 'package:remas_land_executive_insights/themes/app_colors.dart';

/// 6-digit OTP verification input always laid out LTR for numeric readability.
class LoginOtpInput extends StatefulWidget {
  const LoginOtpInput({
    required this.controllers,
    required this.onChanged,
    super.key,
    this.hasError = false,
  }) : assert(controllers.length == 6);

  final List<TextEditingController> controllers;
  final ValueChanged<String> onChanged;
  final bool hasError;

  @override
  State<LoginOtpInput> createState() => _LoginOtpInputState();
}

class _LoginOtpInputState extends State<LoginOtpInput> {
  late final List<FocusNode> _focusNodes;

  @override
  void initState() {
    super.initState();
    _focusNodes = List<FocusNode>.generate(6, (_) => FocusNode());
  }

  @override
  void dispose() {
    for (final node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  String get _currentCode =>
      widget.controllers.map((controller) => controller.text).join();

  void _handleChanged(int index, String value) {
    final digits = value.replaceAll(RegExp(r'\D'), '');

    if (digits.length > 1) {
      for (var i = 0; i < 6; i++) {
        final char = i < digits.length ? digits[i] : '';
        widget.controllers[i].text = char;
      }
      final nextIndex = digits.length >= 6 ? 5 : digits.length;
      _focusNodes[nextIndex].requestFocus();
      widget.onChanged(_currentCode);
      return;
    }

    if (digits.isNotEmpty && index < 5) {
      _focusNodes[index + 1].requestFocus();
    } else if (digits.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }

    widget.onChanged(_currentCode);
  }

  @override
  Widget build(BuildContext context) {
    final semantic = context.semanticColors;
    final colorScheme = context.colorScheme;
    final isDark = context.theme.brightness == Brightness.dark;
    final fillColor =
        isDark ? semantic.surfaceElevated : AppColors.surfaceMutedLight;

    final borderColor = widget.hasError ? semantic.danger : semantic.border;
    final baseBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color: borderColor),
    );

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Row(
        children: List<Widget>.generate(6, (index) {
          return Expanded(
            child: Padding(
              padding: EdgeInsets.only(right: index < 5 ? 8 : 0),
              child: SizedBox(
                height: 48,
                child: TextField(
                  key: Key('otp_digit_$index'),
                  controller: widget.controllers[index],
                  focusNode: _focusNodes[index],
                  keyboardType: TextInputType.number,
                  textAlign: TextAlign.center,
                  textInputAction:
                      index < 5 ? TextInputAction.next : TextInputAction.done,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(6),
                  ],
                  style: context.textTheme.titleLarge?.copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: colorScheme.onSurface,
                  ),
                  decoration: InputDecoration(
                    counterText: '',
                    filled: true,
                    fillColor: fillColor,
                    contentPadding: EdgeInsets.zero,
                    border: baseBorder,
                    enabledBorder: baseBorder,
                    focusedBorder: baseBorder.copyWith(
                      borderSide: BorderSide(
                        color: widget.hasError
                            ? semantic.danger
                            : colorScheme.primary,
                        width: 1.5,
                      ),
                    ),
                  ),
                  onChanged: (value) => _handleChanged(index, value),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
