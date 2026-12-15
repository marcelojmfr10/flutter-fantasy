import '../../../teams/domain/entities/team.entity.dart';

final class TournamentTeam {
  const TournamentTeam({required this.id, required this.team});

  final int id;
  final Team team;
}
