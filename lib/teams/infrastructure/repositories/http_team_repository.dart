import 'package:dio/dio.dart';

import '../../../shared/domain/value_objects/page_request.dart';
import '../../../shared/domain/value_objects/paged_result.dart';
import '../../../shared/infrastructure/http/http_support.dart';
import '../../domain/entities/team.entity.dart';
import '../../domain/entities/team_input.entity.dart';
import '../../domain/repositories/team.repository.dart';
import '../mappers/team.mapper.dart';

final class HttpTeamRepository implements TeamRepository {
  HttpTeamRepository({required this.dio});

  final Dio dio;
  static const _path = 'api/teams';

  @override
  Future<PagedResult<Team>> getPage(PageRequest request) =>
      fetchPage(dio, _path, request, teamFromJson);

  @override
  Future<List<Team>> getCombo(int countryId) =>
      fetchList(dio, '$_path/combo/$countryId', teamFromJson);

  @override
  Future<void> save(TeamInput input) => guard(() {
    final data = {
      'id': input.id ?? 0,
      'name': input.name.trim(),
      'countryId': input.countryId,
      'isImageSquare': input.isImageSquare,
      'image': input.imageBase64,
    };
    return input.id == null
        ? dio.post<Object>('$_path/full', data: data)
        : dio.put<Object>('$_path/full', data: data);
  });

  @override
  Future<void> delete(int id) => guard(() => dio.delete<Object>('$_path/$id'));
}
