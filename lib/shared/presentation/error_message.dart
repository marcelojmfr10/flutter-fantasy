import '../domain/errors/domain_errors.dart';
import 'l10n.dart';

/// Texto para mostrar un error: traduce los códigos conocidos.
String errorMessage(AppLocalizations l10n, Object error) {
  if (error is! DomainError) return l10n.errorUnexpected;
  return switch (error.message) {
    'ERR001' => l10n.err001,
    'ERR002' => l10n.err002,
    'ERR003' => l10n.err003,
    'ERR004' => l10n.err004,
    'ERR005' => l10n.err005,
    'ERR006' => l10n.err006,
    'ERR007' => l10n.err007,
    'ERR008' => l10n.err008,
    'ERR009' => l10n.err009,
    'ERR010' => l10n.err010,
    'ERR011' => l10n.err011,
    'ERR012' => l10n.err012,
    'ERR013' => l10n.err013,
    'ERR014' => l10n.err014,
    'ERR015' => l10n.err015,
    'ERR016' => l10n.err016,
    'ERR017' => l10n.err017,
    'ERR018' => l10n.err018,
    'ERR019' => l10n.err019,
    'network' => l10n.errorNetwork,
    'unexpected' => l10n.errorUnexpected,
    'forbidden' => l10n.errorForbidden,
    'unauthorized' => l10n.errorUnauthorized,
    'required' => l10n.required,
    'invalidEmail' => l10n.invalidEmail,
    'passwordPolicy' => l10n.passwordPolicy,
    'passwordMismatch' => l10n.passwordMismatch,
    'invalidNumber' => l10n.invalidNumber,
    final message => message,
  };
}
