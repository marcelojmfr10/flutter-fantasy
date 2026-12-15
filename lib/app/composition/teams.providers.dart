import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../teams/application/use_cases/delete_team.use_case.dart';
import '../../teams/application/use_cases/get_teams.use_case.dart';
import '../../teams/application/use_cases/get_teams_combo.use_case.dart';
import '../../teams/application/use_cases/save_team.use_case.dart';
import '../../teams/domain/repositories/team.repository.dart';
import '../../teams/infrastructure/repositories/http_team_repository.dart';
import 'core.providers.dart';

final teamRepositoryProvider = Provider<TeamRepository>(
  (ref) => HttpTeamRepository(dio: ref.watch(dioProvider)),
);

final teamsProvider = Provider((ref) {
  final repository = ref.watch(teamRepositoryProvider);
  return (
    getPage: GetTeamsUseCase(repository: repository),
    getCombo: GetTeamsComboUseCase(repository: repository),
    save: SaveTeamUseCase(repository: repository),
    delete: DeleteTeamUseCase(repository: repository),
  );
});
