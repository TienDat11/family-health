class CheckOtpCredentials {
  final String? otp;
  final String? email;

  CheckOtpCredentials({this.otp, this.email});

  Map<String, dynamic> toJson() {
    return {
      "otp": otp,
      "email": email,
    };
  }
}
