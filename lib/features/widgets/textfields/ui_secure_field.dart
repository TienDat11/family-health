part of 'textfields.dart';

class UISecureField extends StatefulWidget {
  final OnTextChanged? onChanged;
  final OnValidated? validator;
  final TextEditingController? controller;
  final String? errorMessage;

  const UISecureField({
    super.key,
    this.onChanged,
    this.validator,
    this.controller,
    this.errorMessage,
  });

  @override
  State<UISecureField> createState() => _UISecureFieldState();
}

class _UISecureFieldState extends State<UISecureField> {
  bool _isObscureText = true;
  late TextEditingController _controller;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
    _errorMessage = widget.errorMessage;
  }

  @override
  void didUpdateWidget(covariant UISecureField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.errorMessage != widget.errorMessage) {
      _errorMessage = widget.errorMessage;
      setState(() {});
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      runSpacing: UISizes.height.h4,
      children: [
        TextField(
          maxLength: 60,
          controller: _controller,
          onChanged: (s) {
            widget.onChanged?.call(s);
            if (widget.validator != null) {
              widget.validator!.call(s);
            }
          },
          style: TextStyle(
            fontFamily: UIFonts.gilroy,
            fontSize: UISizes.font.sp14,
            color: UIColors.text,
            fontWeight: FontWeight.w500,
          ),
          obscureText: _isObscureText,
          cursorColor: UIColors.focusBorder,
          cursorHeight: UISizes.square.r24,
          decoration: InputDecoration(
            counterText: '',
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(UISizes.square.r12),
              borderSide: BorderSide(
                color: _errorMessage.isNullOrEmpty
                    ? UIColors.enableBorder
                    : UIColors.red500,
                width: 1.0,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(UISizes.square.r12),
              borderSide: BorderSide(color: UIColors.focusBorder, width: 1.0),
            ),
            filled: true,
            contentPadding: EdgeInsets.all(UISizes.square.r12),
            fillColor: UIColors.white,
            hintText: context.pleaseEntering,
            hintStyle: TextStyle(
              fontFamily: UIFonts.gilroy,
              fontSize: UISizes.font.sp14,
              color: UIColors.hint,
              fontWeight: FontWeight.w400,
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
        ),
        if (!_errorMessage.isNullOrEmpty)
          UIText(
            title: _errorMessage!,
            titleSize: UISizes.font.sp12,
            titleColor: UIColors.red500,
            fontStyle: FontStyle.italic,
          ),
      ],
    );
  }
}
