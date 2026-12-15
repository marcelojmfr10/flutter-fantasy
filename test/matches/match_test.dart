import 'package:flutter_test/flutter_test.dart';

import '../support/fakes.dart';

void main() {
  final date = DateTime.utc(2027, 1, 10, 15);

  test('se bloquea 10 minutos antes del partido', () {
    final match = buildMatch(date: date);

    expect(match.isLocked(date.subtract(const Duration(minutes: 11))), isFalse);
    expect(match.isLocked(date.subtract(const Duration(minutes: 10))), isTrue);
  });

  test('con marcador está bloqueado aunque falte tiempo', () {
    final match = buildMatch(date: date, goalsLocal: 0);

    expect(match.isLocked(date.subtract(const Duration(days: 1))), isTrue);
  });
}
