import '../../domain/repositories/country.repository.dart';

final class DeleteCountryUseCase {
  const DeleteCountryUseCase({required this.repository});

  final CountryRepository repository;

  Future<void> execute(int id) => repository.delete(id);
}
