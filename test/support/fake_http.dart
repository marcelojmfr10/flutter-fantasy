import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

/// Responde según `handler` y guarda las peticiones; no toca la red.
class FakeAdapter implements HttpClientAdapter {
  FakeAdapter(this.handler);

  final (int status, Object? body) Function(RequestOptions request) handler;
  final requests = <RequestOptions>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    final (status, body) = handler(options);
    // Como el backend: los códigos de error van como texto plano.
    final isText = body is String;
    return ResponseBody.fromString(
      isText ? body : jsonEncode(body),
      status,
      headers: {
        Headers.contentTypeHeader: [
          isText ? 'text/plain' : Headers.jsonContentType,
        ],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

Dio fakeDio(FakeAdapter adapter) =>
    Dio(BaseOptions(baseUrl: 'https://test/'))..httpClientAdapter = adapter;
