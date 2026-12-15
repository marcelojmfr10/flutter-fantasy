import '../../domain/repositories/account.repository.dart';

final class LogoutUseCase {
  const LogoutUseCase({required this.repository});

  final AccountRepository repository;

  Future<void> execute() => repository.logout();
}
