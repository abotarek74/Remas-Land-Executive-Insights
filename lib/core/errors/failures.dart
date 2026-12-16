/// Base class for domain-level failures.
abstract class Failure {
  const Failure(this.message);

  final String message;

  @override
  String toString() => '$runtimeType(message: $message)';
}

/// Represents an unexpected failure within the application.
class UnexpectedFailure extends Failure {
  const UnexpectedFailure([super.message = 'An unexpected error occurred.']);
}

/// Represents a local cache or storage failure.
class CacheFailure extends Failure {
  const CacheFailure([super.message = 'A local storage error occurred.']);
}
