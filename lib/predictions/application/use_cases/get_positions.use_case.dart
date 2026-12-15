import '../../../shared/domain/value_objects/page_request.dart';
import '../../../shared/domain/value_objects/paged_result.dart';
import '../../domain/entities/position.entity.dart';
import '../../domain/repositories/prediction.repository.dart';

final class GetPositionsUseCase {
  const GetPositionsUseCase({required this.repository});

  final PredictionRepository repository;

  Future<PagedResult<Position>> execute(PageRequest request) =>
      repository.getPositions(request);
}
