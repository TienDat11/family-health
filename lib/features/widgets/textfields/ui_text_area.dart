part of 'textfields.dart';

class UITextArea extends StatefulWidget {
  final TextInputType? keyboardType;
  final OnTextChanged? onChanged;
  final OnValidated? validator;
  final TextEditingController? controller;
  final String? errorMessage;

  const UITextArea({
    super.key,
    this.keyboardType,
    this.onChanged,
    this.validator,
    this.controller,
    this.errorMessage,
  });

  @override
  State<UITextArea> createState() => _UITextAreaState();
}

class _UITextAreaState extends State<UITextArea> {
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
  void didUpdateWidget(covariant UITextArea oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.errorMessage != widget.errorMessage) {
      _errorMessage = widget.errorMessage;
      setState(() {});
    }
    if (oldWidget.controller != widget.controller) {
      _controller = widget.controller ?? TextEditingController();
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      runSpacing: UISizes.height.h4,
      children: [
        TextField(
          controller: _controller,
          maxLines: 4,
          minLines: 4,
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
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(UISizes.square.r12),
              borderSide: BorderSide(color: UIColors.focusBorder, width: 1.0),
            ),
            filled: true,
            contentPadding: EdgeInsets.all(UISizes.square.r12),
            fillColor: UIColors.white,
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
