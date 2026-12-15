import '../../../shared/domain/value_objects/validation_rules.dart';
import '../../domain/repositories/account.repository.dart';

final class RecoverPasswordUseCase {
  const RecoverPasswordUseCase({required this.repository});

  final AccountRepository repository;

  Future<void> execute(String email, String language) async {
    requireEmail(email);
    await repository.recoverPassword(email, language);
  }
}
