import '../../domain/entities/group_member.entity.dart';
import '../../domain/repositories/group_member.repository.dart';

final class SetMemberActiveUseCase {
  const SetMemberActiveUseCase({required this.repository});

  final GroupMemberRepository repository;

  Future<void> execute(GroupMember member, {required bool isActive}) =>
      repository.setActive(member, isActive: isActive);
}
