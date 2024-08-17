import 'package:glasses/shared/utils/validation_utils.dart';

extension StringExtension on String {
  bool get isValidEmail {
    if (isEmpty) return false;
    return ValidationUtils.isEmailValid(this);
  }

  bool get isValidPassword {
    if (isEmpty) return false;
    return ValidationUtils.isPasswordValid(this);
  }

  bool get isValidPhoneNumber {
    if (isEmpty) return false;
    return ValidationUtils.isPhoneValid(this);
  }
}
