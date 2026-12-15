import '../errors/domain_errors.dart';

/// Reglas que también aplica el backend; se validan antes de llamar al API.
bool isValidEmail(String value) =>
    RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(value.trim());

bool isValidPassword(String value) =>
    value.length >= 8 &&
    value.length <= 20 &&
    value.contains(RegExp(r'[A-Z]')) &&
    value.contains(RegExp(r'[a-z]')) &&
    value.contains(RegExp(r'[0-9]')) &&
    value.contains(RegExp(r'[^A-Za-z0-9]'));

void requireText(String value) {
  if (value.trim().isEmpty) throw const ValidationError('required');
}

void requireEmail(String value) {
  if (!isValidEmail(value)) throw const ValidationError('invalidEmail');
}

void requireNewPassword(String password, String confirmation) {
  if (!isValidPassword(password)) {
    throw const ValidationError('passwordPolicy');
  }
  if (password != confirmation) {
    throw const ValidationError('passwordMismatch');
  }
}
