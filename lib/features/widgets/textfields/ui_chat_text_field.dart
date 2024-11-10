part of 'textfields.dart';

class UIChatTextField extends StatefulWidget {
  final TextEditingController? controller;
  final String? hint;

  const UIChatTextField({
    super.key,
    this.controller,
    this.hint,
  });

  @override
  State<UIChatTextField> createState() => _UIChatTextFieldState();
}

class _UIChatTextFieldState extends State<UIChatTextField> {
  @override
  void dispose() {
    widget.controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: widget.controller,
      style: TextStyle(
        fontSize: UISizes.font.sp14,
        color: UIColors.text,
        fontWeight: FontWeight.w500,
        fontFamily: UIFonts.gilroy,
      ),
      keyboardType: TextInputType.multiline,
      textInputAction: TextInputAction.newline,
      minLines: 1,
      maxLines: 2,
      cursorColor: UIColors.focusBorder,
      cursorHeight: UISizes.square.r24,
      decoration: InputDecoration(
        counterText: '',
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(UISizes.square.r28),
          borderSide: BorderSide(
            color: UIColors.enableBorder,
            width: 1.0,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(UISizes.square.r28),
          borderSide: BorderSide(
            color: UIColors.enableBorder,
            width: 1.0,
          ),
        ),
        filled: true,
        contentPadding: EdgeInsets.all(UISizes.square.r12),
        fillColor: UIColors.white,
        hintText: widget.hint ?? context.enterMessage,
        hintStyle: TextStyle(
          fontSize: UISizes.font.sp14,
          color: UIColors.hint,
          fontWeight: FontWeight.w400,
          fontFamily: UIFonts.gilroy,
        ),
      ),
    );
  }
}
