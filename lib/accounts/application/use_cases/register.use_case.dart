import '../../domain/entities/register_data.entity.dart';
import '../../domain/repositories/account.repository.dart';

final class RegisterUseCase {
  const RegisterUseCase({required this.repository});

  final AccountRepository repository;

  Future<void> execute(RegisterData data) async {
    data.validate();
    await repository.register(data);
  }
}
