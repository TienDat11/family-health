class FavouriteRequest {
  final bool isFavorite;
  final String userId;
  final String? packageId;
  final String? expertiseTechnicianId;

  FavouriteRequest(
      {required this.isFavorite,
      required this.userId,
      this.packageId,
      this.expertiseTechnicianId});

  Map<String, dynamic> toJson() {
    return {
      'isFavorite': isFavorite,
      'userId': userId,
      'packageId': packageId,
      'expertiseTechnicianId': expertiseTechnicianId,
    };
  }
}
