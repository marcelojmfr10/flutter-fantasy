import '../../../shared/domain/value_objects/validation_rules.dart';
import '../../domain/entities/session.entity.dart';
import '../../domain/repositories/account.repository.dart';

final class LoginUseCase {
  const LoginUseCase({required this.repository});

  final AccountRepository repository;

  Future<Session> execute(String email, String password) async {
    requireEmail(email);
    requireText(password);
    return repository.login(email, password);
  }
}
