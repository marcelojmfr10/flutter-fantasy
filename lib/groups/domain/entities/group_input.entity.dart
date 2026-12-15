import '../../../shared/domain/errors/domain_errors.dart';
import '../../../shared/domain/value_objects/validation_rules.dart';

final class GroupInput {
  const GroupInput({
    required this.name,
    required this.tournamentId,
    required this.isActive,
    this.id,
    this.remarks,
    this.imageBase64,
  });

  /// Null al crear.
  final int? id;
  final String name;
  final int tournamentId;
  final bool isActive;
  final String? remarks;
  final String? imageBase64;

  void validate() {
    requireText(name);
    if (tournamentId <= 0) throw const ValidationError('required');
  }
}
