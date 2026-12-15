import '../../../teams/domain/entities/team.entity.dart';

final class Match {
  const Match({
    required this.id,
    required this.tournamentId,
    required this.date,
    required this.localId,
    required this.visitorId,
    this.local,
    this.visitor,
    this.goalsLocal,
    this.goalsVisitor,
    this.isActive = true,
    this.isClosed = false,
  });

  /// Los pronósticos se cierran este tiempo antes del partido.
  static const lockBefore = Duration(minutes: 10);

  final int id;
  final int tournamentId;

  /// En UTC.
  final DateTime date;
  final int localId;
  final int visitorId;
  final Team? local;
  final Team? visitor;
  final int? goalsLocal;
  final int? goalsVisitor;
  final bool isActive;
  final bool isClosed;

  bool get hasScore => goalsLocal != null || goalsVisitor != null;

  DateTime get lockAt => date.subtract(lockBefore);

  bool isLocked(DateTime nowUtc) => hasScore || !nowUtc.isBefore(lockAt);
}
