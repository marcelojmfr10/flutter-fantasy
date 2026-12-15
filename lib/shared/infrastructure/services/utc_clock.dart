import '../../domain/services/system.clock.dart';

final class UtcClock implements Clock {
  const UtcClock();

  @override
  DateTime nowUtc() => DateTime.now().toUtc();
}
