final class Position {
  const Position({
    required this.email,
    required this.name,
    required this.points,
    this.photo,
  });

  final String email;
  final String name;
  final int points;
  final String? photo;
}
