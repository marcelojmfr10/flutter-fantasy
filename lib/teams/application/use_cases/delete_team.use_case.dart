import '../../domain/repositories/team.repository.dart';

final class DeleteTeamUseCase {
  const DeleteTeamUseCase({required this.repository});

  final TeamRepository repository;

  Future<void> execute(int id) => repository.delete(id);
}
