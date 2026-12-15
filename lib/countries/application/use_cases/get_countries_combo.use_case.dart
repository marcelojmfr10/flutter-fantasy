import '../../domain/entities/country.entity.dart';
import '../../domain/repositories/country.repository.dart';

final class GetCountriesComboUseCase {
  const GetCountriesComboUseCase({required this.repository});

  final CountryRepository repository;

  Future<List<Country>> execute() => repository.getCombo();
}
