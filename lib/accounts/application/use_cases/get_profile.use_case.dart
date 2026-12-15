import '../../domain/entities/user.entity.dart';
import '../../domain/repositories/account.repository.dart';

final class GetProfileUseCase {
  const GetProfileUseCase({required this.repository});

  final AccountRepository repository;

  Future<User> execute() => repository.getProfile();
}
