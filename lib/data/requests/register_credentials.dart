import 'package:glasses/domain/enums/user_type.dart';
import 'package:image_picker/image_picker.dart';

class RegisterCredentials {
  final String fullName;
  final String phoneNumber;
  final String nation;
  final String? email;
  final String password;
  final String? referral;
  final UserType userType;

  RegisterCredentials({
    required this.fullName,
    required this.phoneNumber,
    required this.nation,
    this.email,
    required this.password,
    required this.userType,
    this.referral,
  });

  Map<String, dynamic> toJson() {
    return {
      "fullName": fullName,
      "phone": phoneNumber,
      "nationality": nation,
      "email": email,
      "password": password,
      "referralCode": referral,
      "role": userType.value,
    };
  }
}

class UploadPhotosParams {
  final String id;
  final TechnicianImageType type;
  final List<XFile> files;

  UploadPhotosParams({
    required this.id,
    required this.type,
    this.files = const [],
  });
}
