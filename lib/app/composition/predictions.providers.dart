import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../predictions/application/use_cases/get_balance.use_case.dart';
import '../../predictions/application/use_cases/get_match_predictions.use_case.dart';
import '../../predictions/application/use_cases/get_positions.use_case.dart';
import '../../predictions/application/use_cases/get_prediction.use_case.dart';
import '../../predictions/application/use_cases/get_predictions.use_case.dart';
import '../../predictions/application/use_cases/update_prediction.use_case.dart';
import '../../predictions/domain/repositories/prediction.repository.dart';
import '../../predictions/infrastructure/repositories/http_prediction_repository.dart';
import 'core.providers.dart';

final predictionRepositoryProvider = Provider<PredictionRepository>(
  (ref) => HttpPredictionRepository(dio: ref.watch(dioProvider)),
);

final predictionsProvider = Provider((ref) {
  final repository = ref.watch(predictionRepositoryProvider);
  return (
    getPage: GetPredictionsUseCase(repository: repository),
    getById: GetPredictionUseCase(repository: repository),
    update: UpdatePredictionUseCase(
      repository: repository,
      clock: ref.watch(clockProvider),
    ),
    getByMatch: GetMatchPredictionsUseCase(repository: repository),
    getBalance: GetBalanceUseCase(repository: repository),
    getPositions: GetPositionsUseCase(repository: repository),
  );
});
