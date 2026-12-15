import 'dart:io';

/// Acepta el certificado de desarrollo de ASP.NET, solo en hosts locales.
/// Se llama únicamente en modo debug.
void trustDevCertificate() => HttpOverrides.global = _LocalHttpOverrides();

class _LocalHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) =>
      super.createHttpClient(context)
        ..badCertificateCallback = (_, host, _) =>
            host == 'localhost' || host == '10.0.2.2';
}
