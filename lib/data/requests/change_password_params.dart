class ChangePasswordParams {
  String password;
  String newPassword;

  ChangePasswordParams({
    required this.password,
    required this.newPassword,
  });

  Map<String, dynamic> toJson() {
    return {"currentPassword": password, "newPassword": newPassword};
  }
}
