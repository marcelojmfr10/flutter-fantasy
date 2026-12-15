import '../../domain/entities/prediction.entity.dart';
import '../../domain/repositories/prediction.repository.dart';

final class GetPredictionUseCase {
  const GetPredictionUseCase({required this.repository});

  final PredictionRepository repository;

  Future<Prediction> execute(int id) => repository.getById(id);
}
