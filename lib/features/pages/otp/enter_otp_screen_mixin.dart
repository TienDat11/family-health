mixin EnterOtpScreenMixin {
  Future<void> onResendOTPNow();
  Future<void> onConfirm();

  void confirmOtpFailed();
  void confirmOtpSucceed();
}
