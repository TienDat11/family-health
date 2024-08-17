part of 'textfields.dart';

class UISecureField extends StatefulWidget {
  final OnTextChanged? onChanged;

  const UISecureField({
    super.key,
    this.onChanged,
  });

  @override
  State<UISecureField> createState() => _UISecureFieldState();
}

class _UISecureFieldState extends State<UISecureField> {
  bool _isObscureText = true;

  @override
  Widget build(BuildContext context) {
    return TextField(
      maxLength: 60,
      onChanged: widget.onChanged,
      style: TextStyle(
        fontSize: UISizes.font.sp14,
        color: UIColors.text,
        fontWeight: FontWeight.w500,
        height: UISizes.square.r24 / UISizes.font.sp14,
      ),
      obscureText: _isObscureText,
      cursorColor: UIColors.focusBorder,
      cursorHeight: UISizes.square.r24,
      decoration: InputDecoration(
        counterText: '',
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(UISizes.square.r12),
          borderSide: BorderSide(color: UIColors.enableBorder, width: 1.0),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(UISizes.square.r12),
          borderSide: BorderSide(color: UIColors.focusBorder, width: 1.0),
        ),
        filled: true,
        isCollapsed: true,
        isDense: true,
        contentPadding: EdgeInsets.all(UISizes.square.r12),
        fillColor: UIColors.white,
        hintText: context.pleaseEntering,
        hintStyle: TextStyle(
          fontSize: UISizes.font.sp14,
          color: UIColors.hint,
          fontWeight: FontWeight.w400,
          height: UISizes.square.r24 / UISizes.font.sp14,
        ),
        suffixIconConstraints: BoxConstraints(
          maxHeight: UISizes.square.r48,
          maxWidth: UISizes.square.r48,
          minWidth: UISizes.square.r48,
          minHeight: UISizes.square.r48,
        ),
        suffixIcon: GestureDetector(
          onTap: () {
            setState(() {
              _isObscureText = !_isObscureText;
            });
          },
          child: Padding(
            padding: EdgeInsets.all(UISizes.square.r12),
            child: SvgPicture.asset(
              _isObscureText ? UISvgs.eyeOffSvg : UISvgs.eyeOnSvg,
              height: UISizes.square.r24,
              width: UISizes.square.r24,
            ),
          ),
        ),
      ),
    );
  }
}
