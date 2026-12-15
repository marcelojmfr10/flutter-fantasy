import 'package:dio/dio.dart';

import '../../domain/value_objects/page_request.dart';
import '../../domain/value_objects/paged_result.dart';
import 'to_domain_error.dart';

typedef Json = Map<String, dynamic>;

/// Ejecuta una llamada HTTP convirtiendo `DioException` en error de dominio.
Future<T> guard<T>(Future<T> Function() run) async {
  try {
    return await run();
  } on DioException catch (error) {
    throw toDomainError(error);
  }
}

Map<String, dynamic> pageQuery(PageRequest request) => {
  'page': request.page,
  'recordsnumber': request.recordsNumber,
  if (request.filter.trim().isNotEmpty) 'filter': request.filter.trim(),
  'id': ?request.id,
  'id2': ?request.id2,
  'email': ?request.email,
};

/// El backend pagina con dos endpoints: los registros y el total.
Future<PagedResult<T>> fetchPage<T>(
  Dio dio,
  String resource,
  PageRequest request,
  T Function(Json json) fromJson, {
  String itemsPath = 'paginated',
  String totalPath = 'totalRecordsPaginated',
}) => guard(() async {
  final query = pageQuery(request);
  final (items, total) = await (
    dio.get<List<dynamic>>('$resource/$itemsPath', queryParameters: query),
    dio.get<Object>('$resource/$totalPath', queryParameters: query),
  ).wait;
  return PagedResult(
    items: (items.data ?? const []).cast<Json>().map(fromJson).toList(),
    total: int.parse('${total.data}'),
  );
});

Future<List<T>> fetchList<T>(
  Dio dio,
  String path,
  T Function(Json json) fromJson,
) => guard(() async {
  final response = await dio.get<List<dynamic>>(path);
  return (response.data ?? const []).cast<Json>().map(fromJson).toList();
});

Future<T> fetchOne<T>(Dio dio, String path, T Function(Json json) fromJson) =>
    guard(() async => fromJson((await dio.get<Json>(path)).data!));

/// Las fechas del backend son UTC pero llegan sin zona.
DateTime parseUtc(String value) {
  final date = DateTime.parse(value);
  return date.isUtc
      ? date
      : DateTime.utc(
          date.year,
          date.month,
          date.day,
          date.hour,
          date.minute,
          date.second,
          date.millisecond,
        );
}
