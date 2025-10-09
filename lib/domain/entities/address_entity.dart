class AddressEntity {
  final String id;
  final String name;
  final String phone;
  final String address;
  final bool isDefault;
  final String? province;
  final String? district;
  final String? ward;
  final String? street;
  final double? longitude;
  final double? latitude;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  AddressEntity({
    required this.id,
    required this.name,
    required this.phone,
    required this.address,
    required this.isDefault,
    this.street,
    this.district,
    this.ward,
    this.province,
    this.longitude,
    this.latitude,
    this.createdAt,
    this.updatedAt,
  });
}
