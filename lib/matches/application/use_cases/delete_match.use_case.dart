import '../../domain/repositories/match.repository.dart';

final class DeleteMatchUseCase {
  const DeleteMatchUseCase({required this.repository});

  final MatchRepository repository;

  Future<void> execute(int id) => repository.delete(id);
}
