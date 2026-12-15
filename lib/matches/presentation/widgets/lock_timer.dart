import 'dart:async';

/// Avisa cuando llega el bloqueo del siguiente partido.
class LockTimer {
  Timer? _timer;

  void schedule(
    Iterable<DateTime> lockTimes,
    DateTime nowUtc,
    void Function() onLock,
  ) {
    cancel();
    final pending = lockTimes.where((t) => t.isAfter(nowUtc)).toList()..sort();
    if (pending.isEmpty) return;
    _timer = Timer(
      pending.first.difference(nowUtc) + const Duration(milliseconds: 250),
      () {
        onLock();
        schedule(pending.skip(1), pending.first, onLock);
      },
    );
  }

  void cancel() => _timer?.cancel();
}
