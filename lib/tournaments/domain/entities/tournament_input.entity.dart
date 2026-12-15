import '../../../shared/domain/value_objects/validation_rules.dart';

final class TournamentInput {
  const TournamentInput({
    required this.name,
    required this.isActive,
    this.id,
    this.remarks,
    this.imageBase64,
  });

  /// Null al crear.
  final int? id;
  final String name;
  final bool isActive;
  final String? remarks;
  final String? imageBase64;

  void validate() => requireText(name);
}
