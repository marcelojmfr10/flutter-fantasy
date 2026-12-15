import '../../accounts/domain/entities/session.entity.dart';

/// Guard de rutas. Devuelve a dónde redirigir, o null si puede entrar.
/// El API sigue siendo quien autoriza; esto solo evita pantallas sin permiso.
String? redirectFor(Session? session, String location) {
  final isAuth = location == '/login' || location.startsWith('/login/');
  if (session == null) {
    return location == '/' || isAuth ? null : '/login';
  }
  if (isAuth) return '/groups';
  if (location.startsWith('/admin') && !session.isAdmin) return '/';
  return null;
}
