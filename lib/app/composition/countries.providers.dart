import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../countries/application/use_cases/delete_country.use_case.dart';
import '../../countries/application/use_cases/get_countries.use_case.dart';
import '../../countries/application/use_cases/get_countries_combo.use_case.dart';
import '../../countries/application/use_cases/save_country.use_case.dart';
import '../../countries/domain/repositories/country.repository.dart';
import '../../countries/infrastructure/repositories/http_country_repository.dart';
import 'core.providers.dart';

final countryRepositoryProvider = Provider<CountryRepository>(
  (ref) => HttpCountryRepository(dio: ref.watch(dioProvider)),
);

final countriesProvider = Provider((ref) {
  final repository = ref.watch(countryRepositoryProvider);
  return (
    getPage: GetCountriesUseCase(repository: repository),
    getCombo: GetCountriesComboUseCase(repository: repository),
    save: SaveCountryUseCase(repository: repository),
    delete: DeleteCountryUseCase(repository: repository),
  );
});
