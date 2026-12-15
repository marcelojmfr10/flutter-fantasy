final class Country {
  const Country({required this.id, required this.name, this.teamsCount = 0});

  final int id;
  final String name;
  final int teamsCount;
}
