import '../../../shared/domain/value_objects/page_request.dart';
import '../../../shared/domain/value_objects/paged_result.dart';
import '../../domain/entities/prediction.entity.dart';
import '../../domain/repositories/prediction.repository.dart';

final class GetBalanceUseCase {
  const GetBalanceUseCase({required this.repository});

  final PredictionRepository repository;

  Future<PagedResult<Prediction>> execute(PageRequest request) =>
      repository.getBalance(request);
}
