class ValidationUtils {
  static final _phoneRegex = RegExp(r'^0\d{9,10}$');
  static final _emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );
  static final _passwordRegex = RegExp(
    r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#$&*~]).{8,}$',
  );

  static bool isPhoneValid(String s) {
    return _phoneRegex.hasMatch(s);
  }

  static bool isEmailValid(String s) {
    return _emailRegex.hasMatch(s);
  }

  static bool isPasswordValid(String s) {
    return _passwordRegex.hasMatch(s);
  }
}
