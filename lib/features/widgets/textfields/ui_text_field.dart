part of 'textfields.dart';

class UITextField extends StatefulWidget {
  final TextInputType? keyboardType;
  final OnTextChanged? onChanged;
  final OnValidated? validator;
  final TextEditingController? controller;
  final String? errorMessage;
  final bool enabled;
  final int? maxLines;

  const UITextField({
    super.key,
    this.keyboardType,
    this.onChanged,
    this.validator,
    this.controller,
    this.errorMessage,
    this.enabled = true,
    this.maxLines = 1,
  });

  @override
  State<UITextField> createState() => _UITextFieldState();
}

class _UITextFieldState extends State<UITextField> {
  late TextEditingController _controller;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
    _errorMessage = widget.errorMessage;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant UITextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.errorMessage != widget.errorMessage) {
      _errorMessage = widget.errorMessage;
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      runSpacing: UISizes.height.h4,
      children: [
        TextField(
          maxLines: widget.maxLines,
          enabled: widget.enabled,
          controller: _controller,
          maxLength: 60,
          onChanged: (s) {
            widget.onChanged?.call(s);
            if (widget.validator != null) {
              widget.validator!.call(s);
            }
          },
          style: TextStyle(
            fontSize: UISizes.font.sp14,
            color: UIColors.text,
            fontWeight: FontWeight.w500,
            fontFamily: UIFonts.gilroy,
          ),
          keyboardType: widget.keyboardType,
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
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(UISizes.square.r12),
              borderSide: BorderSide(
                color: UIColors.enableBorder,
                width: 1.0,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(UISizes.square.r12),
              borderSide: BorderSide(color: UIColors.focusBorder, width: 1.0),
            ),
            filled: true,
            contentPadding: EdgeInsets.all(UISizes.square.r12),
            fillColor: widget.enabled ? UIColors.white : UIColors.enableBorder,
            hintText: context.pleaseEntering,
            hintStyle: TextStyle(
              fontSize: UISizes.font.sp14,
              color: UIColors.hint,
              fontWeight: FontWeight.w400,
              fontFamily: UIFonts.gilroy,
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
