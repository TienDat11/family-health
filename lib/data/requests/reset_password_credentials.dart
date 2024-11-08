class ResetPasswordCredentials {
  final String? email;
  final String? password;

  ResetPasswordCredentials({this.email, this.password});

  Map<String, dynamic> toJson() {
    return {
      "email": email,
      "password": password,
    };
  }
}
