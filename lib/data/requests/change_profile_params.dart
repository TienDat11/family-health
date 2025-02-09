class ChangeProfileParams {
  final String? fullName;
  final String? email;
  final String? birth;
  final String? gender;
  final String? phone;

  ChangeProfileParams({
    this.fullName,
    this.email,
    this.birth,
    this.gender,
    this.phone,
  });

  Map<String, dynamic> toJson() {
    return {
      if (fullName != null) "fullName": fullName,
      if (email != null) "email": email,
      if (birth != null) "birth": birth,
      if (gender != null) "gender": gender,
      if (phone != null) "phone": phone
    };
  }
}
//hoàng json
