import '../../../shared/domain/value_objects/validation_rules.dart';
import '../../domain/repositories/account.repository.dart';

final class ChangePasswordUseCase {
  const ChangePasswordUseCase({required this.repository});

  final AccountRepository repository;

  Future<void> execute(String current, String next, String confirmation) async {
    requireText(current);
    requireNewPassword(next, confirmation);
    await repository.changePassword(current, next, confirmation);
  }
}
