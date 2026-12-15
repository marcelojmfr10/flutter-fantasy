import '../../domain/entities/tournament.entity.dart';
import '../../domain/repositories/tournament.repository.dart';

final class GetTournamentsComboUseCase {
  const GetTournamentsComboUseCase({required this.repository});

  final TournamentRepository repository;

  Future<List<Tournament>> execute() => repository.getCombo();
}
