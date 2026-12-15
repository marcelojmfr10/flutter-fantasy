import 'dart:convert';

import 'package:dio/dio.dart';

import '../../domain/errors/domain_errors.dart';

/// Traduce una respuesta HTTP fallida al error de dominio equivalente.
DomainError toDomainError(DioException error) {
  final response = error.response;
  if (response == null) return const NetworkError();

  final message = _messageFrom(response.data);
  return switch (response.statusCode) {
    400 when message == 'ERR001' => const NotFoundError(),
    400 when message == 'ERR003' => const ConflictError(),
    400 => ValidationError(message ?? 'unexpected'),
    401 => const UnauthorizedError(),
    403 => const ForbiddenError(),
    404 => const NotFoundError(),
    _ => const UnexpectedError(),
  };
}

/// El backend responde texto plano (`ERRxxx`), un `IdentityError`
/// (`{code, description}`) o el `ProblemDetails` de la validación del modelo.
String? _messageFrom(Object? data) {
  var body = data;
  if (body is String) {
    final text = body.trim();
    if (text.startsWith('{') || text.startsWith('"')) {
      try {
        body = jsonDecode(text);
      } on FormatException {
        return text;
      }
    } else {
      return text.isEmpty ? null : text;
    }
  }
  if (body is String) return body;
  if (body is! Map) return null;

  final errors = body['errors'];
  if (errors is Map && errors.isNotEmpty) {
    final first = errors.values.first;
    if (first is List && first.isNotEmpty) return first.first.toString();
  }
  return (body['description'] ?? body['title'])?.toString();
}
