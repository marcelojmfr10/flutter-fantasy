import '../../../shared/domain/value_objects/page_request.dart';
import '../../../shared/domain/value_objects/paged_result.dart';
import '../../../teams/domain/entities/team.entity.dart';
import '../entities/tournament_team.entity.dart';

abstract interface class TournamentTeamRepository {
  /// `request.id` es el torneo.
  Future<PagedResult<TournamentTeam>> getPage(PageRequest request);
  Future<List<Team>> getTeams(int tournamentId);
  Future<void> add(int tournamentId, int teamId);
  Future<void> delete(int id);
}
