import '../../domain/repositories/auth_session_repository.dart';

/// Placeholder session repository used until backend authentication and
/// secure token storage (e.g. flutter_secure_storage) are integrated.
///
/// Always reports `false` for [hasStoredSession] so biometric verification
/// never bypasses normal login or invents an authenticated session.
class InMemoryAuthSessionRepository implements AuthSessionRepository {
  const InMemoryAuthSessionRepository();

  @override
  Future<bool> hasStoredSession() async => false;

  @override
  Future<bool> isBiometricUnlockEnabled() async => false;
}
