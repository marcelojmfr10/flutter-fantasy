import '../../domain/repositories/tournament.repository.dart';

final class DeleteTournamentUseCase {
  const DeleteTournamentUseCase({required this.repository});

  final TournamentRepository repository;

  Future<void> execute(int id) => repository.delete(id);
}
