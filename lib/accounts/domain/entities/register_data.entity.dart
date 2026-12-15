import '../../../shared/domain/value_objects/validation_rules.dart';

final class RegisterData {
  const RegisterData({
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.phoneNumber,
    required this.password,
    required this.passwordConfirm,
    required this.countryId,
    required this.countryName,
    required this.language,
    this.photoBase64,
  });

  final String email;
  final String firstName;
  final String lastName;
  final String phoneNumber;
  final String password;
  final String passwordConfirm;
  final int countryId;
  final String countryName;
  final String language;
  final String? photoBase64;

  void validate() {
    requireEmail(email);
    requireText(firstName);
    requireText(lastName);
    requireText(phoneNumber);
    requireNewPassword(password, passwordConfirm);
  }
}
