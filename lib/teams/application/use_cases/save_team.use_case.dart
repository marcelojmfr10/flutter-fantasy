import '../../domain/entities/team_input.entity.dart';
import '../../domain/repositories/team.repository.dart';

final class SaveTeamUseCase {
  const SaveTeamUseCase({required this.repository});

  final TeamRepository repository;

  Future<void> execute(TeamInput input) async {
    input.validate();
    await repository.save(input);
  }
}
