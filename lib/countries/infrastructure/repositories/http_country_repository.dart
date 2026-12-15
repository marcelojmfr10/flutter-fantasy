import 'package:dio/dio.dart';

import '../../../shared/domain/value_objects/page_request.dart';
import '../../../shared/domain/value_objects/paged_result.dart';
import '../../../shared/infrastructure/http/http_support.dart';
import '../../domain/entities/country.entity.dart';
import '../../domain/repositories/country.repository.dart';

final class HttpCountryRepository implements CountryRepository {
  HttpCountryRepository({required this.dio});

  final Dio dio;
  static const _path = 'api/countries';

  @override
  Future<PagedResult<Country>> getPage(PageRequest request) =>
      fetchPage(dio, _path, request, _toEntity);

  @override
  Future<List<Country>> getCombo() => fetchList(dio, '$_path/combo', _toEntity);

  @override
  Future<void> create(String name) =>
      guard(() => dio.post<Object>(_path, data: {'name': name}));

  @override
  Future<void> update(int id, String name) =>
      guard(() => dio.put<Object>(_path, data: {'id': id, 'name': name}));

  @override
  Future<void> delete(int id) => guard(() => dio.delete<Object>('$_path/$id'));

  static Country _toEntity(Json json) => Country(
    id: json['id'] as int,
    name: json['name'] as String,
    teamsCount: json['teamsCount'] as int? ?? 0,
  );
}
