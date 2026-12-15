import '../../../shared/domain/value_objects/page_request.dart';
import '../../../shared/domain/value_objects/paged_result.dart';
import '../entities/register_data.entity.dart';
import '../entities/session.entity.dart';
import '../entities/user.entity.dart';

abstract interface class AccountRepository {
  Future<Session> login(String email, String password);
  Future<Session?> restoreSession();
  Future<void> logout();
  Future<void> register(RegisterData data);
  Future<void> recoverPassword(String email, String language);
  Future<void> resendConfirmation(String email, String language);
  Future<void> changePassword(String current, String next, String confirmation);
  Future<User> getProfile();
  Future<Session> updateProfile(User user, {String? photoBase64});
  Future<PagedResult<User>> getUsers(PageRequest request);
}
