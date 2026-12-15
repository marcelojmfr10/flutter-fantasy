import '../../../shared/domain/value_objects/validation_rules.dart';
import '../../domain/repositories/country.repository.dart';

final class SaveCountryUseCase {
  const SaveCountryUseCase({required this.repository});

  final CountryRepository repository;

  /// Crea si `id` es null; si no, actualiza.
  Future<void> execute({int? id, required String name}) async {
    requireText(name);
    final value = name.trim();
    return id == null ? repository.create(value) : repository.update(id, value);
  }
}
