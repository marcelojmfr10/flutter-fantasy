final class Group {
  const Group({
    required this.id,
    required this.name,
    required this.code,
    required this.tournamentId,
    required this.isActive,
    this.tournamentName = '',
    this.tournamentImage,
    this.adminEmail = '',
    this.adminName = '',
    this.image,
    this.remarks,
    this.membersCount = 0,
  });

  final int id;
  final String name;
  final String code;
  final int tournamentId;
  final String tournamentName;
  final String? tournamentImage;
  final String adminEmail;
  final String adminName;
  final String? image;
  final String? remarks;
  final bool isActive;
  final int membersCount;

  bool isManagedBy(String email) =>
      adminEmail.toLowerCase() == email.toLowerCase();
}
