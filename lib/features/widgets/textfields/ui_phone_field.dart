part of 'textfields.dart';

class UIPhoneField extends StatefulWidget {
  final TextEditingController? controller;
  final OnPhoneChanged? onPhoneChanged;
  const UIPhoneField({
    super.key,
    this.controller,
    this.onPhoneChanged,
  });

  @override
  State<UIPhoneField> createState() => _UIPhoneFieldState();
}

class _UIPhoneFieldState extends State<UIPhoneField> {
  late TextEditingController _controller;
  bool _isValid = false;
  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
    _controller.addListener(_onTextChanged);
  }

  void _onTextChanged() {
    final phoneText = _controller.text.trim();
    _isValid = phoneText.isValidPhoneNumber;
    widget.onPhoneChanged?.call(_isValid, phoneText);
    setState(() {});
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      maxLength: 11,
      controller: _controller,
      style: TextStyle(
        fontSize: UISizes.font.sp14,
        color: UIColors.text,
        fontWeight: FontWeight.w500,
        height: UISizes.square.r24 / UISizes.font.sp14,
      ),
      keyboardType: TextInputType.phone,
      cursorColor: UIColors.focusBorder,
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
        isDense: true,
        contentPadding: EdgeInsets.symmetric(
          vertical: UISizes.square.r12,
          horizontal: UISizes.square.r12,
        ),
        isCollapsed: true,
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
        suffixIcon: _isValid
            ? Padding(
                padding: EdgeInsets.all(UISizes.square.r12),
                child: SvgPicture.asset(
                  UISvgs.checkSvg,
                  // _isObscureText ? UISvgs.eyeOffSvg : UISvgs.eyeOnSvg,
                  height: UISizes.square.r24,
                  width: UISizes.square.r24,
                ),
              )
            : null,
      ),
    );
  }
}
