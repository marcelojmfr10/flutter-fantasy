import '../../domain/repositories/group_member.repository.dart';

/// Solo un miembro activo puede pronosticar.
final class CheckMemberActiveUseCase {
  const CheckMemberActiveUseCase({required this.repository});

  final GroupMemberRepository repository;

  Future<bool> execute(int groupId, String email) async =>
      (await repository.findByEmail(groupId, email))?.isActive ?? false;
}
