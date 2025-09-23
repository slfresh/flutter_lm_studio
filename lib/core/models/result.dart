sealed class Result<S, E extends Exception> {
  const Result();

  bool get isSuccess => this is Success<S, E>;
  bool get isFailure => this is Failure<S, E>;

  S? get valueOrNull => isSuccess ? (this as Success<S, E>).value : null;
  E? get errorOrNull => isFailure ? (this as Failure<S, E>).exception : null;

  T fold<T>(T Function(S) onSuccess, T Function(E) onFailure) {
    if (this is Success<S, E>) {
      return onSuccess((this as Success<S, E>).value);
    } else {
      return onFailure((this as Failure<S, E>).exception);
    }
  }
}

final class Success<S, E extends Exception> extends Result<S, E> {
  const Success(this.value);
  final S value;
}

final class Failure<S, E extends Exception> extends Result<S, E> {
  const Failure(this.exception);
  final E exception;
}