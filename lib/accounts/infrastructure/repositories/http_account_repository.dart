import 'package:dio/dio.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

import '../../../shared/domain/services/session.storage.dart';
import '../../../shared/domain/value_objects/page_request.dart';
import '../../../shared/domain/value_objects/paged_result.dart';
import '../../../shared/infrastructure/http/http_support.dart';
import '../../domain/entities/register_data.entity.dart';
import '../../domain/entities/session.entity.dart';
import '../../domain/entities/user.entity.dart';
import '../../domain/repositories/account.repository.dart';

final class HttpAccountRepository implements AccountRepository {
  HttpAccountRepository({required this.dio, required this.storage});

  final Dio dio;
  final SessionStorage storage;

  static const _path = 'api/accounts';
  static const _claims =
      'http://schemas.xmlsoap.org/ws/2005/05/identity/claims';

  @override
  Future<Session> login(String email, String password) => guard(() async {
    final response = await dio.post<Json>(
      '$_path/Login',
      data: {'email': email.trim(), 'password': password},
    );
    return _store(response.data!);
  });

  @override
  Future<Session?> restoreSession() async {
    try {
      final token = await storage.read();
      if (token == null) return null;
      if (!JwtDecoder.isExpired(token)) return _toSession(token);
    } catch (_) {
      // Token o almacenamiento ilegible: se descarta la sesión.
    }
    await storage.delete();
    return null;
  }

  @override
  Future<void> logout() => storage.delete();

  @override
  Future<void> register(RegisterData data) => guard(
    () => dio.post<Object>(
      '$_path/CreateUser',
      data: {
        'email': data.email.trim(),
        'userName': data.email.trim(),
        'firstName': data.firstName.trim(),
        'lastName': data.lastName.trim(),
        'phoneNumber': data.phoneNumber.trim(),
        'password': data.password,
        'passwordConfirm': data.passwordConfirm,
        'language': data.language,
        'countryId': data.countryId,
        'country': {'id': data.countryId, 'name': data.countryName},
        'photo': data.photoBase64,
        'userType': 1,
      },
    ),
  );

  @override
  Future<void> recoverPassword(String email, String language) => guard(
    () => dio.post<Object>(
      '$_path/RecoverPassword',
      data: {'email': email.trim(), 'language': language},
    ),
  );

  @override
  Future<void> resendConfirmation(String email, String language) => guard(
    () => dio.post<Object>(
      '$_path/ResendToken',
      data: {'email': email.trim(), 'language': language},
    ),
  );

  @override
  Future<void> changePassword(
    String current,
    String next,
    String confirmation,
  ) => guard(
    () => dio.post<Object>(
      '$_path/changePassword',
      data: {
        'currentPassword': current,
        'newPassword': next,
        'confirm': confirmation,
      },
    ),
  );

  @override
  Future<User> getProfile() => fetchOne(dio, _path, _toUser);

  @override
  Future<Session> updateProfile(User user, {String? photoBase64}) =>
      guard(() async {
        final response = await dio.put<Json>(
          _path,
          data: {
            'id': user.id,
            'email': user.email,
            'userName': user.email,
            'firstName': user.firstName.trim(),
            'lastName': user.lastName.trim(),
            'phoneNumber': user.phoneNumber.trim(),
            // Solo una foto nueva: el API intenta decodificar lo que llegue.
            'photo': photoBase64,
            'userType': user.isAdmin ? 0 : 1,
            'countryId': user.countryId,
            'country': {'id': user.countryId, 'name': user.countryName},
          },
        );
        return _store(response.data!);
      });

  @override
  Future<PagedResult<User>> getUsers(PageRequest request) =>
      fetchPage(dio, _path, request, _toUser);

  Future<Session> _store(Json body) async {
    final token = body['token'] as String;
    await storage.write(token);
    return _toSession(token);
  }

  static Session _toSession(String token) {
    final claims = JwtDecoder.decode(token);
    String? claim(List<String> names) {
      for (final name in names) {
        final value = claims[name];
        if (value != null) return '$value';
      }
      return null;
    }

    final photo = claim(['Photo']);
    return Session(
      email: claim(['unique_name', 'name', '$_claims/name'])!,
      firstName: claim(['FirstName']) ?? '',
      lastName: claim(['LastName']) ?? '',
      photo: (photo ?? '').isEmpty ? null : photo,
      isAdmin:
          claim([
            'role',
            'http://schemas.microsoft.com/ws/2008/06/identity/claims/role',
          ]) ==
          'Admin',
    );
  }

  static User _toUser(Json json) {
    final country = json['country'] as Json?;
    return User(
      id: json['id'] as String,
      email: json['email'] as String? ?? '',
      firstName: json['firstName'] as String? ?? '',
      lastName: json['lastName'] as String? ?? '',
      phoneNumber: json['phoneNumber'] as String? ?? '',
      photo: json['photo'] as String?,
      isAdmin: json['userType'] == 0,
      countryId: json['countryId'] as int? ?? 0,
      countryName: country?['name'] as String? ?? '',
    );
  }
}
