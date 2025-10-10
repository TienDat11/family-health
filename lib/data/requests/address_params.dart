class UpdateAddressParams {
  final String id;
  final String? fullName;
  final String? phone;
  final String? province;
  final String? district;
  final String? ward;
  final String? address;
  final bool? isDefaultAddress;
  final double? latitude;
  final double? longitude;

  UpdateAddressParams({
    required this.id,
    this.fullName,
    this.phone,
    this.province,
    this.district,
    this.ward,
    this.address,
    this.isDefaultAddress,
    this.latitude,
    this.longitude,
  });

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    if (fullName != null) data['fullName'] = fullName;
    if (phone != null) data['phone'] = phone;
    if (province != null) data['province'] = province;
    if (district != null) data['district'] = district;
    if (ward != null) data['ward'] = ward;
    if (address != null) data['address'] = address;
    if (isDefaultAddress != null) data['isDefaultAddress'] = isDefaultAddress;
    if (latitude != null) data['latitude'] = latitude;
    if (longitude != null) data['longitude'] = longitude;
    return data;
  }
}

class AddressParams {
  final String fullName;
  final String phone;
  final String province;
  final String district;
  final String ward;
  final String address;
  final bool isDefaultAddress;
  final double latitude;
  final double longitude;

  AddressParams({
    required this.fullName,
    required this.phone,
    required this.province,
    required this.district,
    required this.ward,
    required this.address,
    required this.isDefaultAddress,
    required this.latitude,
    required this.longitude,
  });

  Map<String, dynamic> toJson() {
    return {
      'fullName': fullName,
      'phone': phone,
      'province': province,
      'district': district,
      'ward': ward,
      'address': address,
      'isDefaultAddress': isDefaultAddress,
      'latitude': latitude,      // FIX: add
      'longitude': longitude,    // FIX: add
    };
  }

  factory AddressParams.fromJson(Map<String, dynamic> json) {
    return AddressParams(
      fullName: json['fullName'],
      phone: json['phone'],
      province: json['province'],
      district: json['district'],
      ward: json['ward'],
      address: json['address'],
      isDefaultAddress: json['isDefaultAddress'],
      longitude: (json['longitude'] as num).toDouble(),
      latitude: (json['latitude'] as num).toDouble(),
    );
  }
}

