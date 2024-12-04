class TechnicianRegisterCredentials {
  final String? fullName;
  final String? email;
  final String? phoneNumber;
  final String? birth;
  final String? gender;
  final String? description;
  final String? password;
  final String? province;
  final String? district;
  final String? ward;
  final String? referral;
  final String? address;

  TechnicianRegisterCredentials({
    required this.fullName,
    required this.email,
    required this.phoneNumber,
    required this.birth,
    required this.gender,
    this.description,
    required this.province,
    required this.district,
    required this.ward,
    required this.address,
    this.referral,
    required this.password,
  });

  Map<String, dynamic> toJson() {
    return {
      "fullName": fullName,
      "email": email,
      "phone": phoneNumber,
      "birth": birth,
      "gender": gender,
      "description": description,
      "password": password,
      "province": province,
      "district": district,
      "ward": ward,
      "address": address
    };
  }
}
