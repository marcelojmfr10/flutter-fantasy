import '../../../shared/domain/value_objects/page_request.dart';
import '../../../shared/domain/value_objects/paged_result.dart';
import '../../domain/entities/group.entity.dart';
import '../../domain/repositories/group.repository.dart';

final class GetGroupsUseCase {
  const GetGroupsUseCase({required this.repository});

  final GroupRepository repository;

  Future<PagedResult<Group>> execute(PageRequest request) =>
      repository.getPage(request);
}
