import '../../domain/entities/tournament_input.entity.dart';
import '../../domain/repositories/tournament.repository.dart';

final class SaveTournamentUseCase {
  const SaveTournamentUseCase({required this.repository});

  final TournamentRepository repository;

  Future<void> execute(TournamentInput input) async {
    input.validate();
    await repository.save(input);
  }
}
