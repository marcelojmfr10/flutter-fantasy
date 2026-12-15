import 'package:dio/dio.dart';

import '../../../matches/infrastructure/mappers/match.mapper.dart';
import '../../../shared/domain/value_objects/page_request.dart';
import '../../../shared/domain/value_objects/paged_result.dart';
import '../../../shared/infrastructure/http/http_support.dart';
import '../../domain/entities/position.entity.dart';
import '../../domain/entities/prediction.entity.dart';
import '../../domain/repositories/prediction.repository.dart';

final class HttpPredictionRepository implements PredictionRepository {
  HttpPredictionRepository({required this.dio});

  final Dio dio;
  static const _path = 'api/predictions';

  @override
  Future<PagedResult<Prediction>> getPage(PageRequest request) =>
      fetchPage(dio, _path, request, _toEntity);

  @override
  Future<Prediction> getById(int id) => fetchOne(dio, '$_path/$id', _toEntity);

  @override
  Future<void> update(Prediction prediction) => guard(
    () => dio.put<Object>(
      '$_path/full',
      data: {
        'id': prediction.id,
        'tournamentId': prediction.tournamentId,
        'groupId': prediction.groupId,
        'matchId': prediction.matchId,
        'userId': prediction.userId,
        'goalsLocal': prediction.goalsLocal,
        'goalsVisitor': prediction.goalsVisitor,
      },
    ),
  );

  @override
  Future<PagedResult<Prediction>> getByMatch(PageRequest request) => fetchPage(
    dio,
    _path,
    request,
    _toEntity,
    itemsPath: 'paginatedAllPredictions',
    totalPath: 'totalRecordsPaginatedAllPredictions',
  );

  @override
  Future<PagedResult<Prediction>> getBalance(PageRequest request) => fetchPage(
    dio,
    _path,
    request,
    _toEntity,
    itemsPath: 'paginatedBalance',
    totalPath: 'totalRecordsBalance',
  );

  @override
  Future<PagedResult<Position>> getPositions(PageRequest request) => fetchPage(
    dio,
    _path,
    request,
    _toPosition,
    itemsPath: 'positions',
    totalPath: 'totalRecordsForPositionsPaginated',
  );

  static Prediction _toEntity(Json json) {
    final user = json['user'] as Json?;
    return Prediction(
      id: json['id'] as int,
      tournamentId: json['tournamentId'] as int,
      groupId: json['groupId'] as int,
      matchId: json['matchId'] as int,
      userId: json['userId'] as String,
      match: matchFromJson(json['match'] as Json),
      goalsLocal: json['goalsLocal'] as int?,
      goalsVisitor: json['goalsVisitor'] as int?,
      points: json['points'] as int?,
      userName: user?['fullName'] as String? ?? '',
      userPhoto: user?['photo'] as String?,
    );
  }

  static Position _toPosition(Json json) {
    final user = json['user'] as Json;
    return Position(
      email: user['email'] as String? ?? '',
      name: user['fullName'] as String? ?? '',
      photo: user['photo'] as String?,
      points: json['points'] as int? ?? 0,
    );
  }
}
