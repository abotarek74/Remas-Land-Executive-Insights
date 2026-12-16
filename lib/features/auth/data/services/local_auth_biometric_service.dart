import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';

import '../../domain/entities/biometric_auth_result.dart';

/// Contract for checking and executing device biometric authentication.
abstract class BiometricAuthService {
  Future<BiometricAvailability> checkAvailability();

  Future<BiometricAuthResult> authenticate({
    required String localizedReason,
  });
}

/// Implementation backed by Flutter's `local_auth` package supporting
/// fingerprint authentication where available and enrolled on the device.
class LocalAuthBiometricService implements BiometricAuthService {
  LocalAuthBiometricService({LocalAuthentication? localAuth})
      : _localAuth = localAuth ?? LocalAuthentication();

  final LocalAuthentication _localAuth;

  @override
  Future<BiometricAvailability> checkAvailability() async {
    try {
      final isSupported = await _localAuth.isDeviceSupported();
      final canCheck = await _localAuth.canCheckBiometrics;
      if (!isSupported && !canCheck) {
        return BiometricAvailability.notSupported;
      }

      final enrolled = await _localAuth.getAvailableBiometrics();
      final hasSupportedBiometric = enrolled.any(
        (type) =>
            type == BiometricType.fingerprint ||
            type == BiometricType.strong ||
            type == BiometricType.weak,
      );

      if (!hasSupportedBiometric) {
        return canCheck
            ? BiometricAvailability.notEnrolled
            : BiometricAvailability.notSupported;
      }

      return BiometricAvailability.available;
    } on LocalAuthException catch (e) {
      if (e.code == LocalAuthExceptionCode.noBiometricsEnrolled ||
          e.code == LocalAuthExceptionCode.noCredentialsSet) {
        return BiometricAvailability.notEnrolled;
      }
      return BiometricAvailability.notSupported;
    } on MissingPluginException {
      return BiometricAvailability.notSupported;
    } on PlatformException {
      return BiometricAvailability.notSupported;
    }
  }

  @override
  Future<BiometricAuthResult> authenticate({
    required String localizedReason,
  }) async {
    final availability = await checkAvailability();
    if (availability == BiometricAvailability.notSupported) {
      return const BiometricAuthResult(
        status: BiometricAuthStatus.unavailable,
      );
    }
    if (availability == BiometricAvailability.notEnrolled) {
      return const BiometricAuthResult(
        status: BiometricAuthStatus.notEnrolled,
      );
    }

    try {
      final enrolled = await _localAuth.getAvailableBiometrics();
      final authenticated = await _localAuth.authenticate(
        localizedReason: localizedReason,
        biometricOnly: true,
        persistAcrossBackgrounding: true,
      );

      return BiometricAuthResult(
        status: authenticated
            ? BiometricAuthStatus.success
            : BiometricAuthStatus.failed,
        availableTypes: enrolled,
      );
    } on LocalAuthException catch (e) {
      final status = switch (e.code) {
        LocalAuthExceptionCode.userCanceled ||
        LocalAuthExceptionCode.systemCanceled ||
        LocalAuthExceptionCode.timeout =>
          BiometricAuthStatus.canceled,
        LocalAuthExceptionCode.noBiometricsEnrolled ||
        LocalAuthExceptionCode.noCredentialsSet =>
          BiometricAuthStatus.notEnrolled,
        LocalAuthExceptionCode.noBiometricHardware ||
        LocalAuthExceptionCode.biometricHardwareTemporarilyUnavailable ||
        LocalAuthExceptionCode.uiUnavailable =>
          BiometricAuthStatus.unavailable,
        _ => BiometricAuthStatus.error,
      };
      return BiometricAuthResult(status: status, errorCode: e.code);
    } on MissingPluginException {
      return const BiometricAuthResult(
        status: BiometricAuthStatus.unavailable,
      );
    } on PlatformException {
      return const BiometricAuthResult(status: BiometricAuthStatus.error);
    }
  }
}
