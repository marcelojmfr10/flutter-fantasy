import '../../../shared/domain/value_objects/page_request.dart';
import '../../../shared/domain/value_objects/paged_result.dart';
import '../../domain/entities/prediction.entity.dart';
import '../../domain/repositories/prediction.repository.dart';

final class GetPredictionsUseCase {
  const GetPredictionsUseCase({required this.repository});

  final PredictionRepository repository;

  Future<PagedResult<Prediction>> execute(PageRequest request) =>
      repository.getPage(request);
}
