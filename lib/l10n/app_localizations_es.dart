// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Fantasy';

  @override
  String get homeTitle => 'Pronósticos de fútbol';

  @override
  String get homeSubtitle => 'Juega con tus amigos y descubre quién sabe más';

  @override
  String get home => 'Inicio';

  @override
  String get myGroups => 'Mis grupos';

  @override
  String get countries => 'Países';

  @override
  String get country => 'País';

  @override
  String get teams => 'Equipos';

  @override
  String get team => 'Equipo';

  @override
  String get tournaments => 'Torneos';

  @override
  String get tournament => 'Torneo';

  @override
  String get matches => 'Partidos';

  @override
  String get match => 'Partido';

  @override
  String get users => 'Usuarios';

  @override
  String get login => 'Iniciar sesión';

  @override
  String get logout => 'Cerrar sesión';

  @override
  String get register => 'Registrarse';

  @override
  String get profile => 'Mi perfil';

  @override
  String get email => 'Correo';

  @override
  String get password => 'Contraseña';

  @override
  String get currentPassword => 'Contraseña actual';

  @override
  String get newPassword => 'Nueva contraseña';

  @override
  String get confirmPassword => 'Confirmar contraseña';

  @override
  String get changePassword => 'Cambiar contraseña';

  @override
  String get forgotPassword => '¿Olvidaste tu contraseña?';

  @override
  String get recoverPassword => 'Recuperar contraseña';

  @override
  String get resendConfirmation => 'Reenviar correo de confirmación';

  @override
  String get send => 'Enviar';

  @override
  String get firstName => 'Nombre';

  @override
  String get lastName => 'Apellido';

  @override
  String get phoneNumber => 'Teléfono';

  @override
  String get photo => 'Foto';

  @override
  String get image => 'Imagen';

  @override
  String get chooseImage => 'Elegir imagen';

  @override
  String get camera => 'Cámara';

  @override
  String get gallery => 'Galería';

  @override
  String get save => 'Guardar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get delete => 'Borrar';

  @override
  String get edit => 'Editar';

  @override
  String get create => 'Nuevo';

  @override
  String get retry => 'Reintentar';

  @override
  String get search => 'Buscar';

  @override
  String get noRecords => 'No hay registros';

  @override
  String get name => 'Nombre';

  @override
  String get remarks => 'Observaciones';

  @override
  String get active => 'Activo';

  @override
  String get inactive => 'Inactivo';

  @override
  String get activate => 'Activar';

  @override
  String get deactivate => 'Desactivar';

  @override
  String get code => 'Código';

  @override
  String get admin => 'Administrador';

  @override
  String get members => 'Miembros';

  @override
  String get joinGroup => 'Unirse a un grupo';

  @override
  String get join => 'Unirse';

  @override
  String get groupCode => 'Código del grupo';

  @override
  String get newGroup => 'Nuevo grupo';

  @override
  String get editGroup => 'Editar grupo';

  @override
  String groupCreated(Object code, Object name) {
    return 'Grupo $name creado. Código de invitación: $code';
  }

  @override
  String get copyCode => 'Copiar código de invitación';

  @override
  String codeCopied(Object code) {
    return 'Código $code copiado';
  }

  @override
  String get joined =>
      'Te uniste al grupo. El administrador debe activarte para pronosticar.';

  @override
  String membersCount(Object count) {
    return 'Miembros: $count';
  }

  @override
  String teamsCount(Object count) {
    return 'Equipos: $count';
  }

  @override
  String matchesCount(Object count) {
    return 'Partidos: $count';
  }

  @override
  String get predictions => 'Pronósticos';

  @override
  String get prediction => 'Pronóstico';

  @override
  String get positions => 'Posiciones';

  @override
  String points(Object points) {
    return 'Puntos: $points';
  }

  @override
  String get balance => 'Balance de pronósticos';

  @override
  String get watchPredictions => 'Ver pronósticos';

  @override
  String get realScore => 'Marcador real';

  @override
  String get predictedScore => 'Marcador pronosticado';

  @override
  String get userNotActive => 'Aún no estás activo en este grupo';

  @override
  String get locked => 'Este partido ya no admite pronósticos';

  @override
  String get localTeam => 'Equipo local';

  @override
  String get visitorTeam => 'Equipo visitante';

  @override
  String get goalsLocal => 'Goles local';

  @override
  String get goalsVisitor => 'Goles visitante';

  @override
  String get date => 'Fecha';

  @override
  String get time => 'Hora';

  @override
  String get matchActive => 'Partido activo';

  @override
  String get newMatch => 'Nuevo partido';

  @override
  String get editMatch => 'Editar partido';

  @override
  String get closeMatch => 'Cerrar partido';

  @override
  String get closeMatchWarning =>
      'El marcador será definitivo y se asignarán los puntos.';

  @override
  String get addTeam => 'Agregar equipo';

  @override
  String get squareImage => 'Imagen cuadrada';

  @override
  String confirmDelete(Object name) {
    return '¿Borrar $name?';
  }

  @override
  String get savedOk => 'Guardado';

  @override
  String get deletedOk => 'Borrado';

  @override
  String get emailSent => 'Revisa tu correo y sigue las instrucciones';

  @override
  String get registered =>
      'Cuenta creada. Confírmala desde el correo que te enviamos.';

  @override
  String get passwordChanged => 'Contraseña actualizada';

  @override
  String get required => 'Este campo es obligatorio';

  @override
  String get invalidEmail => 'Correo no válido';

  @override
  String get passwordPolicy =>
      'De 8 a 20 caracteres, con mayúscula, minúscula, número y símbolo';

  @override
  String get passwordMin => 'Mínimo 6 caracteres';

  @override
  String get passwordMismatch => 'Las contraseñas no coinciden';

  @override
  String get invalidNumber => 'Número no válido';

  @override
  String get errorNetwork => 'No se puede conectar con el servidor';

  @override
  String get errorUnexpected => 'Algo salió mal';

  @override
  String get errorForbidden => 'No tienes permiso para esta acción';

  @override
  String get errorUnauthorized => 'Tu sesión expiró, inicia sesión de nuevo';

  @override
  String get err001 => 'Registro no encontrado';

  @override
  String get err002 =>
      'No se puede borrar, porque tiene registros relacionados';

  @override
  String get err003 => 'Ya existe el registro que estás intentando crear';

  @override
  String get err004 => 'El código del país no es válido';

  @override
  String get err005 => 'El código del equipo no es válido';

  @override
  String get err006 => 'Email o contraseña incorrectos';

  @override
  String get err007 =>
      'Ha superado el máximo número de intentos, su cuenta está bloqueada, intente de nuevo en 5 minutos';

  @override
  String get err008 =>
      'El usuario no ha sido habilitado, sigue las instrucciones del correo enviado';

  @override
  String get err009 => 'El código del torneo no es válido';

  @override
  String get err010 => 'El código del equipo local no es válido';

  @override
  String get err011 => 'El código del equipo visitante no es válido';

  @override
  String get err012 => 'El código del partido no es válido';

  @override
  String get err013 => 'El código del usuario no es válido';

  @override
  String get err014 => 'El código del grupo no es válido';

  @override
  String get err015 => 'El código de usuario grupo no es válido';

  @override
  String get err016 => 'El código de la predicción no es válido';

  @override
  String get err017 => 'El código del grupo no es válido';

  @override
  String get err018 => 'Este partido ya no admite predicciones';

  @override
  String get err019 => 'No estás activo en este grupo';
}
