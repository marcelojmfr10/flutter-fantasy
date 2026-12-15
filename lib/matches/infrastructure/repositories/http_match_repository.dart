import 'package:dio/dio.dart';

import '../../../shared/domain/value_objects/page_request.dart';
import '../../../shared/domain/value_objects/paged_result.dart';
import '../../../shared/infrastructure/http/http_support.dart';
import '../../domain/entities/match.entity.dart';
import '../../domain/entities/match_input.entity.dart';
import '../../domain/repositories/match.repository.dart';
import '../mappers/match.mapper.dart';

final class HttpMatchRepository implements MatchRepository {
  HttpMatchRepository({required this.dio});

  final Dio dio;
  static const _path = 'api/matches';

  @override
  Future<PagedResult<Match>> getPage(PageRequest request) =>
      fetchPage(dio, _path, request, matchFromJson);

  @override
  Future<void> save(MatchInput input) => guard(() {
    final data = {
      'id': input.id ?? 0,
      'tournamentId': input.tournamentId,
      'date': input.date.toUtc().toIso8601String(),
      'isActive': input.isActive,
      'localId': input.localId,
      'visitorId': input.visitorId,
      'goalsLocal': input.goalsLocal,
      'goalsVisitor': input.goalsVisitor,
    };
    return input.id == null
        ? dio.post<Object>('$_path/full', data: data)
        : dio.put<Object>('$_path/full', data: data);
  });

  @override
  Future<void> delete(int id) => guard(() => dio.delete<Object>('$_path/$id'));
}
