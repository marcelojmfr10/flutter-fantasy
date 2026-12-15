import '../../domain/entities/session.entity.dart';
import '../../domain/repositories/account.repository.dart';

final class RestoreSessionUseCase {
  const RestoreSessionUseCase({required this.repository});

  final AccountRepository repository;

  Future<Session?> execute() => repository.restoreSession();
}
