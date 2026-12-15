import '../../../shared/domain/value_objects/page_request.dart';
import '../../../shared/domain/value_objects/paged_result.dart';
import '../entities/group.entity.dart';
import '../entities/group_input.entity.dart';

abstract interface class GroupRepository {
  /// Solo los grupos del usuario autenticado.
  Future<PagedResult<Group>> getPage(PageRequest request);
  Future<Group> getById(int id);
  Future<Group> create(GroupInput input);
  Future<void> update(GroupInput input);

  /// Crea los pronósticos que falten (miembros o partidos nuevos).
  Future<void> ensurePredictions(int groupId);
}
