import '../../../shared/domain/value_objects/page_request.dart';
import '../../../shared/domain/value_objects/paged_result.dart';
import '../entities/match.entity.dart';
import '../entities/match_input.entity.dart';

abstract interface class MatchRepository {
  /// `request.id` es el torneo.
  Future<PagedResult<Match>> getPage(PageRequest request);
  Future<void> save(MatchInput input);
  Future<void> delete(int id);
}
