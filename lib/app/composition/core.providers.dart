import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../shared/domain/services/session.storage.dart';
import '../../shared/domain/services/system.clock.dart';
import '../../shared/infrastructure/http/api_client.dart';
import '../../shared/infrastructure/services/secure_session_storage.dart';
import '../../shared/infrastructure/services/utc_clock.dart';

/// Se sobrescribe en `main` con la configuración del entorno.
final apiUrlProvider = Provider<String>((_) => throw UnimplementedError());

final sessionStorageProvider = Provider<SessionStorage>(
  (_) => SecureSessionStorage(),
);

final clockProvider = Provider<Clock>((_) => const UtcClock());

/// Avisa cuando el API rechaza el token.
final sessionExpiredProvider = Provider<StreamController<void>>((ref) {
  final controller = StreamController<void>.broadcast();
  ref.onDispose(controller.close);
  return controller;
});

final dioProvider = Provider((ref) {
  final expired = ref.watch(sessionExpiredProvider);
  return createApiClient(
    baseUrl: ref.watch(apiUrlProvider),
    storage: ref.watch(sessionStorageProvider),
    onUnauthorized: () => expired.add(null),
  );
});
