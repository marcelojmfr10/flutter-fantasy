import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/composition/accounts.providers.dart';
import '../../../app/composition/core.providers.dart';
import '../../domain/entities/session.entity.dart';

final sessionProvider = AsyncNotifierProvider<SessionController, Session?>(
  SessionController.new,
);

class SessionController extends AsyncNotifier<Session?> {
  @override
  Future<Session?> build() {
    final subscription = ref
        .watch(sessionExpiredProvider)
        .stream
        .listen((_) => logout());
    ref.onDispose(subscription.cancel);
    return ref.watch(accountsProvider).restoreSession.execute();
  }

  Future<void> login(String email, String password) async {
    final session = await ref
        .read(accountsProvider)
        .login
        .execute(email, password);
    state = AsyncData(session);
  }

  Future<void> logout() async {
    await ref.read(accountsProvider).logout.execute();
    state = const AsyncData(null);
  }

  void replace(Session session) => state = AsyncData(session);
}
