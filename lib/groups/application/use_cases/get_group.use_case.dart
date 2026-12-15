import '../../domain/entities/group.entity.dart';
import '../../domain/repositories/group.repository.dart';

final class GetGroupUseCase {
  const GetGroupUseCase({required this.repository});

  final GroupRepository repository;

  Future<Group> execute(int id) => repository.getById(id);
}
