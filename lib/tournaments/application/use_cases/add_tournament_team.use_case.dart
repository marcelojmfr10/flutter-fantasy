import '../../domain/repositories/tournament_team.repository.dart';

final class AddTournamentTeamUseCase {
  const AddTournamentTeamUseCase({required this.repository});

  final TournamentTeamRepository repository;

  Future<void> execute(int tournamentId, int teamId) =>
      repository.add(tournamentId, teamId);
}
