/// Base class for data-layer exceptions.
abstract class AppException implements Exception {
  const AppException(this.message);

  final String message;

  @override
  String toString() => '$runtimeType(message: $message)';
}

/// Exception thrown when local cache or storage operations fail.
class CacheException extends AppException {
  const CacheException([super.message = 'Cache operation failed.']);
}
