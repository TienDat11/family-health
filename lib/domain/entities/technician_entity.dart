class TechnicianEntity {
  final String id;
  final String name;
  final String? thumbnail;
  final bool isFavorite;

  TechnicianEntity({
    required this.id,
    required this.name,
    this.thumbnail,
    this.isFavorite = false,
  });
}
