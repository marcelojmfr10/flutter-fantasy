import '../../domain/repositories/tournament_team.repository.dart';

final class RemoveTournamentTeamUseCase {
  const RemoveTournamentTeamUseCase({required this.repository});

  final TournamentTeamRepository repository;

  Future<void> execute(int id) => repository.delete(id);
}
