import '../../../shared/domain/value_objects/page_request.dart';
import '../../../shared/domain/value_objects/paged_result.dart';
import '../../domain/entities/team.entity.dart';
import '../../domain/repositories/team.repository.dart';

final class GetTeamsUseCase {
  const GetTeamsUseCase({required this.repository});

  final TeamRepository repository;

  Future<PagedResult<Team>> execute(PageRequest request) =>
      repository.getPage(request);
}
