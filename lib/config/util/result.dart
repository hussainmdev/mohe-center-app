sealed class Result<T, E> {}

class Success<T> implements Result<T, Never> {
  final T data;

  const Success(this.data);
}

class Failure implements Result<Never, Object?> {
  final Object? message;

  const Failure(this.message);
}