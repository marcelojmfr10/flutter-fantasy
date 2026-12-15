import '../../../shared/domain/errors/domain_errors.dart';
import '../../../shared/domain/services/system.clock.dart';
import '../../domain/entities/prediction.entity.dart';
import '../../domain/repositories/prediction.repository.dart';

final class UpdatePredictionUseCase {
  const UpdatePredictionUseCase({
    required this.repository,
    required this.clock,
  });

  final PredictionRepository repository;
  final Clock clock;

  Future<void> execute(
    Prediction prediction, {
    required int goalsLocal,
    required int goalsVisitor,
  }) async {
    if (prediction.match.isLocked(clock.nowUtc())) {
      throw const ValidationError('ERR018');
    }
    if (goalsLocal < 0 || goalsVisitor < 0) {
      throw const ValidationError('invalidNumber');
    }
    await repository.update(
      prediction.copyWith(goalsLocal: goalsLocal, goalsVisitor: goalsVisitor),
    );
  }
}
