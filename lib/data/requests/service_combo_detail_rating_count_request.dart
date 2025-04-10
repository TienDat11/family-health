class ServiceComboDetailRatingCountRequest {
  final String? packageId;
  final String? monthComboId;
  final String? star;
  final String? search;

  ServiceComboDetailRatingCountRequest({
    this.packageId,
    this.monthComboId,
    this.star,
    this.search,
  }) {
    if (packageId == null && monthComboId == null) {
      throw ArgumentError("Phải cung cấp một trong hai tham số: packageId hoặc monthComboId");
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    if (packageId != null) data['packageId'] = packageId;
    if (monthComboId != null) data['monthComboId'] = monthComboId;
    if (star != null) data['star'] = star;
    if (search != null) data['search'] = search;
    return data;
  }
}