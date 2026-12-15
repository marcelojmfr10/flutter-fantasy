import 'dart:convert';

import 'package:flutter_fantasy/accounts/infrastructure/repositories/http_account_repository.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/fake_http.dart';
import '../support/fakes.dart';

/// Token sin firma válida: la app solo lee los claims.
String jwt(Map<String, Object> claims) {
  String part(Object value) =>
      base64Url.encode(utf8.encode(jsonEncode(value))).replaceAll('=', '');
  return '${part({'alg': 'HS256'})}.${part(claims)}.firma';
}

void main() {
  final claims = {
    'unique_name': 'ana@x.com',
    'role': 'Admin',
    'FirstName': 'Ana',
    'LastName': 'Ruiz',
    'Photo': '',
  };
  final future =
      DateTime.now().add(const Duration(days: 1)).millisecondsSinceEpoch ~/
      1000;

  test('el login guarda el token y lee los claims', () async {
    final storage = InMemorySessionStorage();
    final token = jwt({...claims, 'exp': future});
    final repository = HttpAccountRepository(
      dio: fakeDio(FakeAdapter((_) => (200, {'token': token}))),
      storage: storage,
    );

    final session = await repository.login('ana@x.com', 'secreto');

    expect(storage.token, token);
    expect(session.email, 'ana@x.com');
    expect(session.isAdmin, isTrue);
    expect(session.photo, isNull);
  });

  test('un token vencido se descarta', () async {
    final storage = InMemorySessionStorage(jwt({...claims, 'exp': 1}));
    final repository = HttpAccountRepository(
      dio: fakeDio(FakeAdapter((_) => (200, {}))),
      storage: storage,
    );

    expect(await repository.restoreSession(), isNull);
    expect(storage.token, isNull);
  });
}
