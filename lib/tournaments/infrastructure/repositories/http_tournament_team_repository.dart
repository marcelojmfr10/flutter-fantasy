import 'package:dio/dio.dart';

import '../../../shared/domain/value_objects/page_request.dart';
import '../../../shared/domain/value_objects/paged_result.dart';
import '../../../shared/infrastructure/http/http_support.dart';
import '../../../teams/domain/entities/team.entity.dart';
import '../../../teams/infrastructure/mappers/team.mapper.dart';
import '../../domain/entities/tournament_team.entity.dart';
import '../../domain/repositories/tournament_team.repository.dart';

final class HttpTournamentTeamRepository implements TournamentTeamRepository {
  HttpTournamentTeamRepository({required this.dio});

  final Dio dio;
  static const _path = 'api/tournamentTeams';

  @override
  Future<PagedResult<TournamentTeam>> getPage(PageRequest request) =>
      fetchPage(dio, _path, request, _toEntity);

  @override
  Future<List<Team>> getTeams(int tournamentId) => fetchList(
    dio,
    '$_path/combo/$tournamentId',
    (json) => _toEntity(json).team,
  );

  @override
  Future<void> add(int tournamentId, int teamId) => guard(
    () => dio.post<Object>(
      '$_path/full',
      data: {'tournamentId': tournamentId, 'teamId': teamId},
    ),
  );

  @override
  Future<void> delete(int id) => guard(() => dio.delete<Object>('$_path/$id'));

  static TournamentTeam _toEntity(Json json) => TournamentTeam(
    id: json['id'] as int,
    team: teamFromJson(json['team'] as Json),
  );
}
