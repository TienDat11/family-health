import 'package:glasses/shared/utils/validation_utils.dart';

extension StringExtension on String? {
  bool get isValidEmail {
    if (this == null || this!.isEmpty) return false;
    return ValidationUtils.isEmailValid(this!);
  }

  bool get isValidPassword {
    if (this == null || this!.isEmpty) return false;
    return ValidationUtils.isPasswordValid(this!);
  }

  bool get isValidPhoneNumber {
    if (this == null || this!.isEmpty) return false;
    return ValidationUtils.isPhoneValid(this!);
  }

  bool get isNullOrEmpty {
    if (this == null || this!.isEmpty) return true;
    return false;
  }
}
