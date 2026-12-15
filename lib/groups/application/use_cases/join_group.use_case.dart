import '../../../shared/domain/value_objects/validation_rules.dart';
import '../../domain/repositories/group_member.repository.dart';

final class JoinGroupUseCase {
  const JoinGroupUseCase({required this.repository});

  final GroupMemberRepository repository;

  Future<void> execute(String code) async {
    requireText(code);
    await repository.join(code.trim().toUpperCase());
  }
}
