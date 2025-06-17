class FavouriteRequest {
  final String? uuId;
  final bool isFavorite;
  final String userId;
  final String? packageId;
  final String? expertiseTechnicianId;

  FavouriteRequest(
      {this.uuId,
      required this.isFavorite,
      required this.userId,
      this.packageId,
      this.expertiseTechnicianId});

  Map<String, dynamic> toJson() {
    return {
      'uuId': uuId,
      'isFavorite': isFavorite,
      'userId': userId,
      'packageId': packageId,
      'expertiseTechnicianId': expertiseTechnicianId,
    };
  }
}
