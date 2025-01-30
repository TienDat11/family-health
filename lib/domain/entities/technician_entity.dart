class TechnicianEntity {
  final String? expertiseId;
  final String id;
  final String name;
  final String? thumbnail;
  final bool isFavorite;

  TechnicianEntity({
    this.expertiseId,
    required this.id,
    required this.name,
    this.thumbnail,
    this.isFavorite = false,
  });

  Map<String, dynamic> toJson() {
    return {
      "expertiseId": expertiseId,
      "id": id,
      "name": name,
      "thumbnail": thumbnail,
      "isFavorite": isFavorite,
    };
  }
}
