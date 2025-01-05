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

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "thumbnail": thumbnail,
      "isFavorite": isFavorite,
    };
  }
}
