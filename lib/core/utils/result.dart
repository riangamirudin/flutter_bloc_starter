/// Result class untuk menangani success atau failure
sealed class Result<T> {
  const Result();

  /// Pattern matching untuk Result
  R when<R>({
    required R Function(T data) success,
    required R Function(String message) error,
  }) {
    return switch (this) {
      Success<T>(:final data) => success(data),
      Error<T>(:final message) => error(message),
    };
  }
}

/// Success result
class Success<T> extends Result<T> {
  final T data;

  const Success(this.data);
}

/// Error result
class Error<T> extends Result<T> {
  final String message;

  const Error(this.message);
}

