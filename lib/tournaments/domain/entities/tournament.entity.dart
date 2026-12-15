final class Tournament {
  const Tournament({
    required this.id,
    required this.name,
    required this.isActive,
    this.image,
    this.remarks,
    this.teamsCount = 0,
    this.matchesCount = 0,
  });

  final int id;
  final String name;
  final String? image;
  final bool isActive;
  final String? remarks;
  final int teamsCount;
  final int matchesCount;
}
