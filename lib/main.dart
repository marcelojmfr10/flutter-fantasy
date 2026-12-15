import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/composition/core.providers.dart';
import 'app/presentation/app.dart';
import 'shared/infrastructure/http/dev_certificate.dart';

void main() {
  if (kDebugMode) trustDevCertificate();

  runApp(
    ProviderScope(
      // Los errores se muestran con un botón de reintento, sin reintentos solos.
      retry: (_, _) => null,
      overrides: [apiUrlProvider.overrideWithValue(_apiUrl())],
      child: const App(),
    ),
  );
}

/// `--dart-define=API_URL=...`; por defecto el backend local.
String _apiUrl() {
  const configured = String.fromEnvironment('API_URL');
  if (configured.isNotEmpty) return configured;
  // El emulador Android llega al equipo anfitrión por 10.0.2.2.
  return !kIsWeb && defaultTargetPlatform == TargetPlatform.android
      ? 'https://10.0.2.2:7135/'
      : 'https://localhost:7135/';
}
