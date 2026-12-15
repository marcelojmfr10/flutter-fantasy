import '../../../shared/domain/value_objects/page_request.dart';
import '../../../shared/domain/value_objects/paged_result.dart';
import '../../domain/entities/user.entity.dart';
import '../../domain/repositories/account.repository.dart';

final class GetUsersUseCase {
  const GetUsersUseCase({required this.repository});

  final AccountRepository repository;

  Future<PagedResult<User>> execute(PageRequest request) =>
      repository.getUsers(request);
}
