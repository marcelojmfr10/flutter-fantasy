import '../../domain/entities/group.entity.dart';
import '../../domain/entities/group_input.entity.dart';
import '../../domain/repositories/group.repository.dart';

final class CreateGroupUseCase {
  const CreateGroupUseCase({required this.repository});

  final GroupRepository repository;

  Future<Group> execute(GroupInput input) async {
    input.validate();
    return repository.create(input);
  }
}
