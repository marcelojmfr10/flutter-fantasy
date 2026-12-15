# flutter_fantasy

App Flutter que consume el API Fantasy. Arquitectura de `.claude/skills/clean-architecture`, adaptada a Dart.
Donde la skill (escrita para TypeScript) y este archivo difieran, manda este archivo.

## Capas

`domain ← application ← infrastructure / presentation`

```
lib/
  app/composition/     # composition root: providers de Riverpod, un archivo por módulo
  app/presentation/    # App, router, guard, drawer, inicio
  shared/              # errores, paginación, HTTP, sesión, widgets comunes
  <modulo>/            # accounts, countries, teams, tournaments, matches, groups, predictions
    domain/{entities,repositories}/
    application/use_cases/
    infrastructure/{repositories,mappers}/
    presentation/{pages,widgets,providers}/
```

## Reglas

- `domain` es Dart puro. `application` solo importa `domain`.
- `presentation` no importa `infrastructure` ni usa `dio`: pide los casos de uso a `app/composition`.
  Única excepción a "solo el composition root instancia": `main` llama a `trustDevCertificate()`.
- Un caso de uso por clase, con `execute` y dependencias como parámetros con nombre `required`.
- Implementaciones concretas solo en `app/composition` y en `test/`.
- El JSON no sale de `infrastructure`; serialización a mano, sin generación de código.
- Errores: los repositorios lanzan `DomainError`; la UI los traduce con `errorMessage`.
- Fechas: en UTC en el dominio; `toLocal()` solo al mostrar.
- Textos: siempre `context.l10n`, con la clave en `lib/l10n/app_en.arb` y `app_es.arb`.
- Navegación principal con `context.go` (rutas anidadas) para que el guard vea la ruta.
- Móvil primero: probar a 360 dp.

## Nombres

`group.entity.dart`, `group.repository.dart`, `http_group_repository.dart`,
`get_groups.use_case.dart`, `groups_page.dart`. Código en inglés; comentarios, pruebas y README en español.

## Pieza nueva

Entidad → interfaz de repositorio → `Http…Repository` → caso de uso → provider → pantalla → ruta → test.
Un README por módulo (no por carpeta).

## Antes de terminar

`flutter analyze` y `flutter test` sin fallos.
