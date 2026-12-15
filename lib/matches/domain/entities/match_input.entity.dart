import '../../../shared/domain/errors/domain_errors.dart';

final class MatchInput {
  const MatchInput({
    required this.tournamentId,
    required this.date,
    required this.localId,
    required this.visitorId,
    required this.isActive,
    this.id,
    this.goalsLocal,
    this.goalsVisitor,
  });

  /// Null al crear.
  final int? id;
  final int tournamentId;
  final DateTime date;
  final int localId;
  final int visitorId;
  final bool isActive;
  final int? goalsLocal;
  final int? goalsVisitor;

  void validate() {
    if (localId <= 0 || visitorId <= 0) {
      throw const ValidationError('required');
    }
    if ((goalsLocal ?? 0) < 0 || (goalsVisitor ?? 0) < 0) {
      throw const ValidationError('invalidNumber');
    }
  }
}
