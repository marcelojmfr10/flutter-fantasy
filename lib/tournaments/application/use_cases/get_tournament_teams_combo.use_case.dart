import '../../../teams/domain/entities/team.entity.dart';
import '../../domain/repositories/tournament_team.repository.dart';

final class GetTournamentTeamsComboUseCase {
  const GetTournamentTeamsComboUseCase({required this.repository});

  final TournamentTeamRepository repository;

  Future<List<Team>> execute(int tournamentId) =>
      repository.getTeams(tournamentId);
}
