final class Team {
  const Team({
    required this.id,
    required this.name,
    required this.countryId,
    this.countryName = '',
    this.image,
    this.isImageSquare = false,
  });

  final int id;
  final String name;
  final String? image;
  final bool isImageSquare;
  final int countryId;
  final String countryName;
}
