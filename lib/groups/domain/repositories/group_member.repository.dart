import '../../../shared/domain/value_objects/page_request.dart';
import '../../../shared/domain/value_objects/paged_result.dart';
import '../entities/group_member.entity.dart';

abstract interface class GroupMemberRepository {
  /// `request.id` es el grupo.
  Future<PagedResult<GroupMember>> getPage(PageRequest request);
  Future<GroupMember?> findByEmail(int groupId, String email);
  Future<void> join(String code);
  Future<void> setActive(GroupMember member, {required bool isActive});
}
