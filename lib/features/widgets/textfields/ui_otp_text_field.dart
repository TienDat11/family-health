part of 'textfields.dart';

class UIOtpTextField extends StatefulWidget {
  final int numberOfFields;
  final OnCodeChanged? onCodeChanged;
  final OnCodeEnteredCompletion? onSubmit;

  const UIOtpTextField({
    super.key,
    this.numberOfFields = 4,
    this.onCodeChanged,
    this.onSubmit,
  });

  @override
  State<UIOtpTextField> createState() => _UiOtpTextFieldState();
}

class _UiOtpTextFieldState extends State<UIOtpTextField> {
  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: UISizes.square.r56,
      height: UISizes.square.r56,
      textStyle: TextStyle(
        fontFamily: UIFonts.gilroy,
        fontSize: UISizes.font.sp18,
        color: UIColors.text,
        fontWeight: FontWeight.w600,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(UISizes.square.r8),
        color: UIColors.white,
      ),
    );

    final focusedPinTheme = PinTheme(
      width: UISizes.square.r56,
      height: UISizes.square.r56,
      textStyle: TextStyle(
        fontFamily: UIFonts.gilroy,
        fontSize: UISizes.font.sp18,
        color: UIColors.primary,
        fontWeight: FontWeight.w600,
      ),
      decoration: BoxDecoration(
        border: Border.all(color: UIColors.primary),
        borderRadius: BorderRadius.circular(UISizes.square.r8),
        color: UIColors.lightBlue50,
      ),
    );

    return Pinput(
      length: widget.numberOfFields,
      defaultPinTheme: defaultPinTheme,
      focusedPinTheme: focusedPinTheme,
      preFilledWidget: UIText(
        title: 'ー',
        titleSize: UISizes.font.sp18,
        titleColor: UIColors.hint,
      ),
      showCursor: false,
      onCompleted: (pinCode) {
        widget.onSubmit?.call(pinCode);
      },
      onChanged: (pinCode) {
        widget.onCodeChanged?.call(
          pinCode.length == widget.numberOfFields,
          pinCode,
        );
      },
    );
  }
}
