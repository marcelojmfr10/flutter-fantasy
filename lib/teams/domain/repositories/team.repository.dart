import '../../../shared/domain/value_objects/page_request.dart';
import '../../../shared/domain/value_objects/paged_result.dart';
import '../entities/team.entity.dart';
import '../entities/team_input.entity.dart';

abstract interface class TeamRepository {
  Future<PagedResult<Team>> getPage(PageRequest request);
  Future<List<Team>> getCombo(int countryId);
  Future<void> save(TeamInput input);
  Future<void> delete(int id);
}
