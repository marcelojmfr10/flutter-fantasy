import '../../domain/entities/team.entity.dart';
import '../../domain/repositories/team.repository.dart';

final class GetTeamsComboUseCase {
  const GetTeamsComboUseCase({required this.repository});

  final TeamRepository repository;

  Future<List<Team>> execute(int countryId) => repository.getCombo(countryId);
}
