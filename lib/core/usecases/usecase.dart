/// Base contract for Clean Architecture domain use cases.
abstract interface class UseCase<T, Params> {
  Future<T> call(Params params);
}

/// Marker parameter class for use cases that take no arguments.
final class NoParams {
  const NoParams();
}
