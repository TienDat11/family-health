part of 'buttons.dart';

class UISearchInput extends StatefulWidget {
  final EdgeInsets padding;
  final String? initialText;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  const UISearchInput({
    super.key,
    this.padding = EdgeInsets.zero,
    this.initialText,
    this.onChanged,
    this.onSubmitted,
  });

  @override
  State<UISearchInput> createState() => _UISearchInputState();
}

class _UISearchInputState extends State<UISearchInput> {
  late final TextEditingController _controller;
  final FocusNode _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialText ?? '');
  }

  @override
  void didUpdateWidget(covariant UISearchInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    if ((widget.initialText ?? '') != _controller.text) {
      _controller.value = TextEditingValue(
        text: widget.initialText ?? '',
        selection: TextSelection.collapsed(
          offset: (widget.initialText ?? '').length,
        ),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: widget.padding,
      height: UISizes.height.h44,
      width: double.infinity,
      alignment: Alignment.centerLeft,
      decoration: BoxDecoration(
        color: UIColors.white,
        borderRadius: BorderRadius.circular(UISizes.height.h22),
        boxShadow: [
          BoxShadow(
            color: UIColors.black.withOpacity(0.04),
            blurRadius: UISizes.square.r8,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Row(
        children: [
          SizedBox(width: UISizes.width.w12),
          SvgPicture.asset(
            UISvgs.searchSvg,
            height: UISizes.square.r20,
            width: UISizes.square.r20,
          ),
          SizedBox(width: UISizes.width.w8),
          Expanded(
            child: TextField(
              focusNode: _focus,
              controller: _controller,
              textInputAction: TextInputAction.search,
              onChanged: widget.onChanged,
              onSubmitted: widget.onSubmitted,
              decoration: InputDecoration(
                hintText: context.search,
                border: InputBorder.none,
                isCollapsed: true,
              ),
              style: TextStyle(
                fontSize: UISizes.font.sp14,
                fontWeight: FontWeight.w300,
                color: UIColors.text,
              ),
            ),
          ),
          if (_controller.text.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.clear, size: 18),
              splashRadius: UISizes.square.r20,
              onPressed: () {
                _controller.clear();
                widget.onChanged?.call('');
                _focus.requestFocus();
                setState(() {});
              },
            ),
          SizedBox(width: UISizes.width.w8),
        ],
      ),
    );
  }
}
