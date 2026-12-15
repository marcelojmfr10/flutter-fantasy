import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../tournaments/application/use_cases/add_tournament_team.use_case.dart';
import '../../tournaments/application/use_cases/delete_tournament.use_case.dart';
import '../../tournaments/application/use_cases/get_tournament_teams.use_case.dart';
import '../../tournaments/application/use_cases/get_tournament_teams_combo.use_case.dart';
import '../../tournaments/application/use_cases/get_tournaments.use_case.dart';
import '../../tournaments/application/use_cases/get_tournaments_combo.use_case.dart';
import '../../tournaments/application/use_cases/remove_tournament_team.use_case.dart';
import '../../tournaments/application/use_cases/save_tournament.use_case.dart';
import '../../tournaments/domain/repositories/tournament.repository.dart';
import '../../tournaments/domain/repositories/tournament_team.repository.dart';
import '../../tournaments/infrastructure/repositories/http_tournament_repository.dart';
import '../../tournaments/infrastructure/repositories/http_tournament_team_repository.dart';
import 'core.providers.dart';

final tournamentRepositoryProvider = Provider<TournamentRepository>(
  (ref) => HttpTournamentRepository(dio: ref.watch(dioProvider)),
);

final tournamentTeamRepositoryProvider = Provider<TournamentTeamRepository>(
  (ref) => HttpTournamentTeamRepository(dio: ref.watch(dioProvider)),
);

final tournamentsProvider = Provider((ref) {
  final repository = ref.watch(tournamentRepositoryProvider);
  final teams = ref.watch(tournamentTeamRepositoryProvider);
  return (
    getPage: GetTournamentsUseCase(repository: repository),
    getCombo: GetTournamentsComboUseCase(repository: repository),
    save: SaveTournamentUseCase(repository: repository),
    delete: DeleteTournamentUseCase(repository: repository),
    getTeams: GetTournamentTeamsUseCase(repository: teams),
    getTeamsCombo: GetTournamentTeamsComboUseCase(repository: teams),
    addTeam: AddTournamentTeamUseCase(repository: teams),
    removeTeam: RemoveTournamentTeamUseCase(repository: teams),
  );
});
