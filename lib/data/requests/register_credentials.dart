class RegisterCredentials {
  final String fullName;
  final String phoneNumber;
  final String? email;
  final String password;
  final String? referral;

  RegisterCredentials({
    required this.fullName,
    required this.phoneNumber,
    this.email,
    required this.password,
    this.referral,
  });

  Map<String, dynamic> toJson() {
    return {
      "fullName": fullName,
      "phone": phoneNumber,
      "email": email,
      "password": password,
      "referralCode": referral,
      "role": "client",
    };
  }
}
