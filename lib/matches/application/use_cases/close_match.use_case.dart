import '../../domain/entities/match.entity.dart';
import '../../domain/entities/match_input.entity.dart';
import '../../domain/repositories/match.repository.dart';

/// El marcador final cierra el partido y el API asigna los puntos.
final class CloseMatchUseCase {
  const CloseMatchUseCase({required this.repository});

  final MatchRepository repository;

  Future<void> execute(Match match, int goalsLocal, int goalsVisitor) async {
    final input = MatchInput(
      id: match.id,
      tournamentId: match.tournamentId,
      date: match.date,
      localId: match.localId,
      visitorId: match.visitorId,
      isActive: match.isActive,
      goalsLocal: goalsLocal,
      goalsVisitor: goalsVisitor,
    )..validate();
    await repository.save(input);
  }
}
