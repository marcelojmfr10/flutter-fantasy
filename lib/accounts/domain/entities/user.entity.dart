final class User {
  const User({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.countryId,
    required this.countryName,
    this.phoneNumber = '',
    this.photo,
    this.isAdmin = false,
  });

  final String id;
  final String email;
  final String firstName;
  final String lastName;
  final String phoneNumber;
  final String? photo;
  final bool isAdmin;
  final int countryId;
  final String countryName;

  String get fullName => '$firstName $lastName';

  User copyWith({
    String? firstName,
    String? lastName,
    String? phoneNumber,
    int? countryId,
    String? countryName,
  }) => User(
    id: id,
    email: email,
    firstName: firstName ?? this.firstName,
    lastName: lastName ?? this.lastName,
    phoneNumber: phoneNumber ?? this.phoneNumber,
    photo: photo,
    isAdmin: isAdmin,
    countryId: countryId ?? this.countryId,
    countryName: countryName ?? this.countryName,
  );
}
