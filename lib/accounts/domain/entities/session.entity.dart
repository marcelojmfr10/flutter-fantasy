/// Usuario autenticado, según los datos del token.
final class Session {
  const Session({
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.isAdmin,
    this.photo,
  });

  final String email;
  final String firstName;
  final String lastName;
  final String? photo;
  final bool isAdmin;

  String get fullName => '$firstName $lastName';
}
