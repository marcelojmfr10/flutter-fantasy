import '../../../shared/domain/value_objects/page_request.dart';
import '../../../shared/domain/value_objects/paged_result.dart';
import '../../domain/entities/tournament.entity.dart';
import '../../domain/repositories/tournament.repository.dart';

final class GetTournamentsUseCase {
  const GetTournamentsUseCase({required this.repository});

  final TournamentRepository repository;

  Future<PagedResult<Tournament>> execute(PageRequest request) =>
      repository.getPage(request);
}
