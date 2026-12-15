import 'package:flutter_fantasy/predictions/application/use_cases/update_prediction.use_case.dart';
import 'package:flutter_fantasy/shared/domain/errors/domain_errors.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/fakes.dart';

void main() {
  final date = DateTime.utc(2027, 1, 10, 15);
  final prediction = buildPrediction(buildMatch(date: date));

  test('guarda el marcador antes del bloqueo', () async {
    final repository = InMemoryPredictionRepository();
    final useCase = UpdatePredictionUseCase(
      repository: repository,
      clock: FixedClock(date.subtract(const Duration(hours: 1))),
    );

    await useCase.execute(prediction, goalsLocal: 2, goalsVisitor: 1);

    expect(repository.saved!.goalsLocal, 2);
    expect(repository.saved!.goalsVisitor, 1);
  });

  test('rechaza un partido bloqueado sin llamar al API', () async {
    final repository = InMemoryPredictionRepository();
    final useCase = UpdatePredictionUseCase(
      repository: repository,
      clock: FixedClock(date),
    );

    await expectLater(
      useCase.execute(prediction, goalsLocal: 1, goalsVisitor: 1),
      throwsA(isA<ValidationError>()),
    );
    expect(repository.saved, isNull);
  });
}
