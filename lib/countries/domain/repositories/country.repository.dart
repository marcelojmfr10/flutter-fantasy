import '../../../shared/domain/value_objects/page_request.dart';
import '../../../shared/domain/value_objects/paged_result.dart';
import '../entities/country.entity.dart';

abstract interface class CountryRepository {
  Future<PagedResult<Country>> getPage(PageRequest request);
  Future<List<Country>> getCombo();
  Future<void> create(String name);
  Future<void> update(int id, String name);
  Future<void> delete(int id);
}
