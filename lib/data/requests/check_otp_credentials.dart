class CheckOtpCredentials {
  final String? otp;
  final String? email;
  final String? phoneNumber;

  CheckOtpCredentials({this.otp, this.email, this.phoneNumber});

  Map<String, dynamic> toJson() {
    return {
      "otp": otp,
      "email": email,
      "phoneNumber": phoneNumber,
    };
  }
}
