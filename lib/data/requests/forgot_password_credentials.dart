class ForgotPasswordCredentials {
  final String? email;

  ForgotPasswordCredentials({this.email});

  Map<String, dynamic> toJson() {
    return {"email": email};
  }
}
