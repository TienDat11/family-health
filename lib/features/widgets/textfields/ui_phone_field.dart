part of 'textfields.dart';

class UIPhoneField extends StatefulWidget {
  final TextEditingController? controller;
  final OnPhoneChanged? onPhoneChanged;
  final OnValidated? validator;
  final String? errorMessage;

  const UIPhoneField({
    super.key,
    this.controller,
    this.onPhoneChanged,
    this.validator,
    this.errorMessage,
  });

  @override
  State<UIPhoneField> createState() => _UIPhoneFieldState();
}

class _UIPhoneFieldState extends State<UIPhoneField> {
  late TextEditingController _controller;
  String? _errorMessage;
  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
    _errorMessage = widget.errorMessage;
  }

  @override
  void didUpdateWidget(covariant UIPhoneField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.errorMessage != oldWidget.errorMessage) {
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
          maxLength: 11,
          controller: _controller,
          onChanged: (s) {
            widget.onPhoneChanged?.call(_errorMessage.isNullOrEmpty, s);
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
          keyboardType: TextInputType.phone,
          cursorColor: UIColors.focusBorder,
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
            suffixIcon:
                (_controller.text.isNotEmpty && _errorMessage.isNullOrEmpty)
                    ? Padding(
                        padding: EdgeInsets.all(UISizes.square.r12),
                        child: SvgPicture.asset(
                          UISvgs.checkSvg,
                          height: UISizes.square.r24,
                          width: UISizes.square.r24,
                        ),
                      )
                    : null,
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
