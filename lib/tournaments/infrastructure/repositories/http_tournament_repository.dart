import 'package:dio/dio.dart';

import '../../../shared/domain/value_objects/page_request.dart';
import '../../../shared/domain/value_objects/paged_result.dart';
import '../../../shared/infrastructure/http/http_support.dart';
import '../../domain/entities/tournament.entity.dart';
import '../../domain/entities/tournament_input.entity.dart';
import '../../domain/repositories/tournament.repository.dart';

final class HttpTournamentRepository implements TournamentRepository {
  HttpTournamentRepository({required this.dio});

  final Dio dio;
  static const _path = 'api/tournaments';

  @override
  Future<PagedResult<Tournament>> getPage(PageRequest request) =>
      fetchPage(dio, _path, request, _toEntity);

  @override
  Future<List<Tournament>> getCombo() =>
      fetchList(dio, '$_path/combo', _toEntity);

  @override
  Future<void> save(TournamentInput input) => guard(() {
    final data = {
      'id': input.id ?? 0,
      'name': input.name.trim(),
      'isActive': input.isActive,
      'remarks': input.remarks,
      'image': input.imageBase64,
    };
    return input.id == null
        ? dio.post<Object>('$_path/full', data: data)
        : dio.put<Object>('$_path/full', data: data);
  });

  @override
  Future<void> delete(int id) => guard(() => dio.delete<Object>('$_path/$id'));

  static Tournament _toEntity(Json json) => Tournament(
    id: json['id'] as int,
    name: json['name'] as String,
    image: json['image'] as String?,
    isActive: json['isActive'] as bool? ?? false,
    remarks: json['remarks'] as String?,
    teamsCount: json['teamsCount'] as int? ?? 0,
    matchesCount: json['matchesCount'] as int? ?? 0,
  );
}
