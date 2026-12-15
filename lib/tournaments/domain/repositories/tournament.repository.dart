import '../../../shared/domain/value_objects/page_request.dart';
import '../../../shared/domain/value_objects/paged_result.dart';
import '../entities/tournament.entity.dart';
import '../entities/tournament_input.entity.dart';

abstract interface class TournamentRepository {
  Future<PagedResult<Tournament>> getPage(PageRequest request);
  Future<List<Tournament>> getCombo();
  Future<void> save(TournamentInput input);
  Future<void> delete(int id);
}
