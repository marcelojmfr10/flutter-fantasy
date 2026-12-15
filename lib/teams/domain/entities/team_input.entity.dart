import '../../../shared/domain/errors/domain_errors.dart';
import '../../../shared/domain/value_objects/validation_rules.dart';

final class TeamInput {
  const TeamInput({
    required this.name,
    required this.countryId,
    this.id,
    this.isImageSquare = false,
    this.imageBase64,
  });

  /// Null al crear.
  final int? id;
  final String name;
  final int countryId;
  final bool isImageSquare;
  final String? imageBase64;

  void validate() {
    requireText(name);
    if (countryId <= 0) throw const ValidationError('required');
  }
}
