import 'package:glasses/shared/constants/constants.dart';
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

  int extractNumber() {
    if (this == null) return -1;
    final regex = RegExp(r'\d+');
    final match = regex.firstMatch(this!);
    if (match != null) {
      return int.parse(match.group(0)!);
    }
    return -1;
  }

  String convertStringToAddress() {
    if (isNullOrEmpty) {
      return Constants.kEmpty;
    }
    return "$this, ";
  }

  String? capitalize() {
    if (isNullOrEmpty) return this;
    return this![0].toUpperCase() + this!.substring(1).toLowerCase();
  }
}
