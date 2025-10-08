class UpdateAddressParams {
  final String id;
  final String fullName;
  final String phone;
  final String province;
  final String district;
  final String ward;
  final String address;
  final bool isDefaultAddress;
  final double latitude;
  final double longitude;

  UpdateAddressParams(
      {required this.id,
      required this.fullName,
      required this.phone,
      required this.province,
      required this.district,
      required this.ward,
      required this.address,
      required this.isDefaultAddress,
      required this.latitude,
      required this.longitude});

  // To map the object to JSON
  Map<String, dynamic> toJson() {
    return {
      'fullName': fullName,
      'phone': phone,
      'province': province,
      'district': district,
      'ward': ward,
      'address': address,
      'isDefaultAddress': isDefaultAddress,
      'latitude': latitude,
      'longitude': longitude,
    };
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

  AddressParams(
      {required this.fullName,
      required this.phone,
      required this.province,
      required this.district,
      required this.ward,
      required this.address,
      required this.isDefaultAddress,
      required this.latitude,
      required this.longitude});

  // To map the object to JSON
  Map<String, dynamic> toJson() {
    return {
      'fullName': fullName,
      'phone': phone,
      'province': province,
      'district': district,
      'ward': ward,
      'address': address,
      'isDefaultAddress': isDefaultAddress,
    };
  }

  // To create an AddressParams object from JSON
  factory AddressParams.fromJson(Map<String, dynamic> json) {
    return AddressParams(
        fullName: json['fullName'],
        phone: json['phone'],
        province: json['province'],
        district: json['district'],
        ward: json['ward'],
        address: json['address'],
        isDefaultAddress: json['isDefaultAddress'],
        longitude: json['longitude'],
        latitude: json['latitude']);
  }
}
