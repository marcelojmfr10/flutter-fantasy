import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../domain/services/session.storage.dart';

final class SecureSessionStorage implements SessionStorage {
  SecureSessionStorage([this._storage = const FlutterSecureStorage()]);

  static const _key = 'token';
  final FlutterSecureStorage _storage;

  @override
  Future<String?> read() => _storage.read(key: _key);

  @override
  Future<void> write(String token) => _storage.write(key: _key, value: token);

  @override
  Future<void> delete() => _storage.delete(key: _key);
}
