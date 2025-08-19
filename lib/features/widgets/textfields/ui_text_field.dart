part of 'textfields.dart';

class UITextField extends StatefulWidget {
  final TextInputType? keyboardType;
  final OnTextChanged? onChanged;
  final OnValidated? validator;
  final TextEditingController? controller;
  final String? errorMessage;
  final bool enabled;
  final int? maxLines;
  final FocusNode? focusNode;
  final bool validateOnChange;
  final bool clearErrorOnFocus;

  const UITextField({
    super.key,
    this.keyboardType,
    this.onChanged,
    this.validator,
    this.controller,
    this.errorMessage,
    this.enabled = true,
    this.maxLines = 1,
    this.focusNode,
    this.validateOnChange = true,
    this.clearErrorOnFocus = true,
  });

  @override
  State<UITextField> createState() => _UITextFieldState();
}

class _UITextFieldState extends State<UITextField> {
  late TextEditingController _controller;
  String? _errorMessage;
  FocusNode? _focusNode;
  bool _ownsFocusNode = false;

  void _attachFocusListener(FocusNode node) {
    node.addListener(() {
      final hasFocus = node.hasFocus;
      if (hasFocus) {
        if (widget.clearErrorOnFocus) {
          if ((_errorMessage ?? '').isNotEmpty) {
            setState(() => _errorMessage = '');
          }
        }
      } else {
        if (widget.validator != null && !widget.validateOnChange) {
          final msg = widget.validator!.call(_controller.text);
          setState(() => _errorMessage = msg);
        }
      }
    });
  }

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
    _errorMessage = widget.errorMessage;
    if (widget.focusNode != null) {
      _focusNode = widget.focusNode;
      _ownsFocusNode = false;
    } else {
      _focusNode = FocusNode();
      _ownsFocusNode = true;
    }
    _attachFocusListener(_focusNode!);
  }

  @override
  void didUpdateWidget(covariant UITextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.errorMessage != widget.errorMessage) {
      _errorMessage = widget.errorMessage;
      setState(() {});
    }
    if (oldWidget.focusNode != widget.focusNode) {
      if (_ownsFocusNode) {
        _focusNode?.dispose();
      }
      if (widget.focusNode != null) {
        _focusNode = widget.focusNode;
        _ownsFocusNode = false;
      } else {
        _focusNode = FocusNode();
        _ownsFocusNode = true;
      }
      _attachFocusListener(_focusNode!);
    }
  }

  @override
  void dispose() {
    if (_ownsFocusNode) {
      _focusNode?.dispose();
    }
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      runSpacing: UISizes.height.h4,
      children: [
        TextField(
          focusNode: _focusNode,
          maxLines: widget.maxLines,
          enabled: widget.enabled,
          controller: _controller,
          maxLength: 60,
          onChanged: (s) {
            widget.onChanged?.call(s);
            if (widget.validator != null && widget.validateOnChange) {
              final msg = widget.validator!.call(s);
              setState(() => _errorMessage = msg);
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
