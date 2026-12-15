/// Errores de dominio. `message` es un código `ERRxxx` del backend, una clave
/// de validación del cliente o un texto ya legible.
sealed class DomainError implements Exception {
  const DomainError(this.message);

  final String message;

  @override
  String toString() => '$runtimeType($message)';
}

final class ValidationError extends DomainError {
  const ValidationError(super.message);
}

final class NotFoundError extends DomainError {
  const NotFoundError([super.message = 'ERR001']);
}

final class ConflictError extends DomainError {
  const ConflictError([super.message = 'ERR003']);
}

final class UnauthorizedError extends DomainError {
  const UnauthorizedError([super.message = 'unauthorized']);
}

final class ForbiddenError extends DomainError {
  const ForbiddenError([super.message = 'forbidden']);
}

final class NetworkError extends DomainError {
  const NetworkError([super.message = 'network']);
}

final class UnexpectedError extends DomainError {
  const UnexpectedError([super.message = 'unexpected']);
}
