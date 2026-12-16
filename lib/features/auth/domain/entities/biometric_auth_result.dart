import 'package:local_auth/local_auth.dart';

/// Device biometric capability and enrollment status.
enum BiometricAvailability {
  available,
  notSupported,
  notEnrolled,
}

/// Outcome of an attempted biometric authentication challenge.
enum BiometricAuthStatus {
  success,
  failed,
  canceled,
  unavailable,
  notEnrolled,
  error,
}

/// Result returned by the biometric authentication service.
class BiometricAuthResult {
  const BiometricAuthResult({
    required this.status,
    this.availableTypes = const <BiometricType>[],
    this.errorCode,
  });

  final BiometricAuthStatus status;
  final List<BiometricType> availableTypes;
  final LocalAuthExceptionCode? errorCode;
}
