import '../../../shared/domain/value_objects/page_request.dart';
import '../../../shared/domain/value_objects/paged_result.dart';
import '../../domain/entities/tournament_team.entity.dart';
import '../../domain/repositories/tournament_team.repository.dart';

final class GetTournamentTeamsUseCase {
  const GetTournamentTeamsUseCase({required this.repository});

  final TournamentTeamRepository repository;

  Future<PagedResult<TournamentTeam>> execute(PageRequest request) =>
      repository.getPage(request);
}
