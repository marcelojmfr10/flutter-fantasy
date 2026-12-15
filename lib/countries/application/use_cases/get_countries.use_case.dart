import '../../../shared/domain/value_objects/page_request.dart';
import '../../../shared/domain/value_objects/paged_result.dart';
import '../../domain/entities/country.entity.dart';
import '../../domain/repositories/country.repository.dart';

final class GetCountriesUseCase {
  const GetCountriesUseCase({required this.repository});

  final CountryRepository repository;

  Future<PagedResult<Country>> execute(PageRequest request) =>
      repository.getPage(request);
}
