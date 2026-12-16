/// Contract for linking biometric login to a previously authenticated
/// and securely stored user session.
abstract class AuthSessionRepository {
  /// Returns true only when a valid executive session has already been
  /// authenticated and persisted in secure storage.
  Future<bool> hasStoredSession();

  /// Returns true if the stored session permits biometric unlock.
  Future<bool> isBiometricUnlockEnabled();
}
