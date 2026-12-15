import '../../../shared/domain/value_objects/validation_rules.dart';
import '../../domain/entities/session.entity.dart';
import '../../domain/entities/user.entity.dart';
import '../../domain/repositories/account.repository.dart';

final class UpdateProfileUseCase {
  const UpdateProfileUseCase({required this.repository});

  final AccountRepository repository;

  Future<Session> execute(User user, {String? photoBase64}) async {
    requireText(user.firstName);
    requireText(user.lastName);
    return repository.updateProfile(user, photoBase64: photoBase64);
  }
}
