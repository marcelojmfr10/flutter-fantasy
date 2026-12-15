import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../matches/application/use_cases/close_match.use_case.dart';
import '../../matches/application/use_cases/delete_match.use_case.dart';
import '../../matches/application/use_cases/get_matches.use_case.dart';
import '../../matches/application/use_cases/save_match.use_case.dart';
import '../../matches/domain/repositories/match.repository.dart';
import '../../matches/infrastructure/repositories/http_match_repository.dart';
import 'core.providers.dart';

final matchRepositoryProvider = Provider<MatchRepository>(
  (ref) => HttpMatchRepository(dio: ref.watch(dioProvider)),
);

final matchesProvider = Provider((ref) {
  final repository = ref.watch(matchRepositoryProvider);
  return (
    getPage: GetMatchesUseCase(repository: repository),
    save: SaveMatchUseCase(repository: repository),
    close: CloseMatchUseCase(repository: repository),
    delete: DeleteMatchUseCase(repository: repository),
  );
});
