import '../../../shared/domain/value_objects/page_request.dart';
import '../../../shared/domain/value_objects/paged_result.dart';
import '../../domain/entities/group_member.entity.dart';
import '../../domain/repositories/group_member.repository.dart';

final class GetMembersUseCase {
  const GetMembersUseCase({required this.repository});

  final GroupMemberRepository repository;

  Future<PagedResult<GroupMember>> execute(PageRequest request) =>
      repository.getPage(request);
}
