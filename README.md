# flutter_fantasy

App móvil de pronósticos de fútbol por grupos. Consume el Web API .NET del proyecto Fantasy (JWT).

## Funciones

- Cuenta: registro, login, perfil, cambio y recuperación de contraseña.
- Grupos: crear, editar, unirse por código, activar miembros.
- Pronósticos (se cierran 10 minutos antes del partido), posiciones y balance.
- Administración (rol `Admin`): países, equipos, torneos, partidos, cierre de partido y usuarios.

## Ejecutar

1. Backend (en su repositorio):
   `dotnet run --project Fantasy/Fantasy.Backend --launch-profile https` → `https://localhost:7135`
2. App:
   `flutter run`

Por defecto la app usa `https://10.0.2.2:7135/` en el emulador Android y `https://localhost:7135/` en el resto.
Para otro servidor: `flutter run --dart-define=API_URL=https://mi-api/`.

En modo debug se acepta el certificado de desarrollo de ASP.NET solo para `localhost` y `10.0.2.2`.
En un teléfono físico hace falta una `API_URL` accesible y con certificado válido.

Los enlaces de confirmar la cuenta y restablecer la contraseña llegan por correo y abren la web
(`Url Frontend` del backend), no la app.

## Comandos

```bash
flutter analyze
flutter test
flutter gen-l10n     # tras tocar lib/l10n/*.arb
flutter build apk
```

## Arquitectura

Clean Architecture por módulos. Ver [CLAUDE.md](CLAUDE.md).

## Pendiente

Tiempo real (SignalR, `/hubs/fantasy`), deep links de los correos y notificaciones push.
