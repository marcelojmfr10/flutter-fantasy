import '../../domain/entities/group_input.entity.dart';
import '../../domain/repositories/group.repository.dart';

final class UpdateGroupUseCase {
  const UpdateGroupUseCase({required this.repository});

  final GroupRepository repository;

  Future<void> execute(GroupInput input) async {
    input.validate();
    await repository.update(input);
  }
}
