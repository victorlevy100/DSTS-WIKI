sealed class Result<T> {
  const Result();

  const factory Result.success(T value) = Success<T>;

  const factory Result.failure(Object error) = Failure<T>;
}

final class Success<T> extends Result<T> {
  final T value;

  const Success(this.value);

  @override
  String toString() => 'Success(value: $value)';
}

final class Failure<T> extends Result<T> {
  final Object error;

  const Failure(this.error);

  @override
  String toString() => 'Failure(error: $error)';
}
