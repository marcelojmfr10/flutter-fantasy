import '../../../shared/domain/value_objects/page_request.dart';
import '../../../shared/domain/value_objects/paged_result.dart';
import '../../domain/entities/match.entity.dart';
import '../../domain/repositories/match.repository.dart';

final class GetMatchesUseCase {
  const GetMatchesUseCase({required this.repository});

  final MatchRepository repository;

  Future<PagedResult<Match>> execute(PageRequest request) =>
      repository.getPage(request);
}
