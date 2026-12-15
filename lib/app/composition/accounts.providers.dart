import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../accounts/application/use_cases/change_password.use_case.dart';
import '../../accounts/application/use_cases/get_profile.use_case.dart';
import '../../accounts/application/use_cases/get_users.use_case.dart';
import '../../accounts/application/use_cases/login.use_case.dart';
import '../../accounts/application/use_cases/logout.use_case.dart';
import '../../accounts/application/use_cases/recover_password.use_case.dart';
import '../../accounts/application/use_cases/register.use_case.dart';
import '../../accounts/application/use_cases/resend_confirmation.use_case.dart';
import '../../accounts/application/use_cases/restore_session.use_case.dart';
import '../../accounts/application/use_cases/update_profile.use_case.dart';
import '../../accounts/domain/repositories/account.repository.dart';
import '../../accounts/infrastructure/repositories/http_account_repository.dart';
import 'core.providers.dart';

final accountRepositoryProvider = Provider<AccountRepository>(
  (ref) => HttpAccountRepository(
    dio: ref.watch(dioProvider),
    storage: ref.watch(sessionStorageProvider),
  ),
);

final accountsProvider = Provider((ref) {
  final repository = ref.watch(accountRepositoryProvider);
  return (
    login: LoginUseCase(repository: repository),
    logout: LogoutUseCase(repository: repository),
    restoreSession: RestoreSessionUseCase(repository: repository),
    register: RegisterUseCase(repository: repository),
    recoverPassword: RecoverPasswordUseCase(repository: repository),
    resendConfirmation: ResendConfirmationUseCase(repository: repository),
    changePassword: ChangePasswordUseCase(repository: repository),
    getProfile: GetProfileUseCase(repository: repository),
    updateProfile: UpdateProfileUseCase(repository: repository),
    getUsers: GetUsersUseCase(repository: repository),
  );
});
