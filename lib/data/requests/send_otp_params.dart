class SendOtpParams {
  final String? phoneNumber;
  final String? email;
  SendOtpParams({
    this.email,
    this.phoneNumber,
  });

  Map<String, dynamic> toJson() {
    return {
      "email": email,
      "phoneNumber": phoneNumber,
    };
  }
}
