import 'package:dio/dio.dart';

import '../../../shared/domain/value_objects/page_request.dart';
import '../../../shared/domain/value_objects/paged_result.dart';
import '../../../shared/infrastructure/http/http_support.dart';
import '../../domain/entities/group.entity.dart';
import '../../domain/entities/group_input.entity.dart';
import '../../domain/repositories/group.repository.dart';

final class HttpGroupRepository implements GroupRepository {
  HttpGroupRepository({required this.dio});

  final Dio dio;
  static const _path = 'api/groups';

  @override
  Future<PagedResult<Group>> getPage(PageRequest request) =>
      fetchPage(dio, _path, request, _toEntity);

  @override
  Future<Group> getById(int id) => fetchOne(dio, '$_path/$id', _toEntity);

  @override
  Future<Group> create(GroupInput input) => guard(() async {
    final response = await dio.post<Json>('$_path/full', data: _toJson(input));
    return _toEntity(response.data!);
  });

  @override
  Future<void> update(GroupInput input) =>
      guard(() => dio.put<Object>('$_path/full', data: _toJson(input)));

  @override
  Future<void> ensurePredictions(int groupId) => guard(
    () => dio.get<Object>('$_path/CheckPredictionsForAllMatches/$groupId'),
  );

  static Json _toJson(GroupInput input) => {
    'id': input.id ?? 0,
    'name': input.name.trim(),
    'tournamentId': input.tournamentId,
    'isActive': input.isActive,
    'remarks': input.remarks,
    'image': input.imageBase64,
    // El DTO los exige, pero el API usa el token y el código ya guardado.
    'adminId': '123456',
    'code': '123456',
  };

  static Group _toEntity(Json json) {
    final admin = json['admin'] as Json?;
    final tournament = json['tournament'] as Json?;
    return Group(
      id: json['id'] as int,
      name: json['name'] as String,
      code: json['code'] as String? ?? '',
      tournamentId: json['tournamentId'] as int,
      tournamentName: tournament?['name'] as String? ?? '',
      tournamentImage: tournament?['image'] as String?,
      adminEmail: admin?['email'] as String? ?? '',
      adminName: admin?['fullName'] as String? ?? '',
      image: json['image'] as String?,
      remarks: json['remarks'] as String?,
      isActive: json['isActive'] as bool? ?? false,
      membersCount: json['membersCount'] as int? ?? 0,
    );
  }
}
