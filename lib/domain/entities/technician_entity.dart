class TechnicianEntity {
  final String? expertiseId;
  final String id;
  final String name;
  final String? thumbnail;
  final String? address;
  final String? ward;
  final String? district;
  final String? province;
  final String? description;
  final bool isFavorite;
  final List<String> images;
  final int averageStar;
  final double longitude;
  final double latitude;

  TechnicianEntity({
    this.expertiseId,
    required this.id,
    required this.name,
    this.thumbnail,
    this.address,
    this.ward,
    this.district,
    this.province,
    this.description,
    this.isFavorite = false,
    this.images = const [],
    this.averageStar = 0,
    this.latitude = 0.0,
    this.longitude = 0.0,
  });
  factory TechnicianEntity.empty() {
    return TechnicianEntity(
      id: '',
      name: '',
      expertiseId: null,
      thumbnail: null,
      address: null,
      ward: null,
      district: null,
      province: null,
      description: null,
      isFavorite: false,
      images: const [],
      averageStar: 0,
      latitude: 0.0,
      longitude: 0.0,
    );
  }
  Map<String, dynamic> toJson() {
    return {
      "expertiseId": expertiseId,
      "id": id,
      "name": name,
      "thumbnail": thumbnail,
      "isFavorite": isFavorite,
      "images": images,
      "averageStar": averageStar,
    };
  }
}
