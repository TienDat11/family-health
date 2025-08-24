part of 'buttons.dart';

class UIOutlineSearchBox extends StatefulWidget {
  final void Function(String value)? onSearch;
  final VoidCallback? onReset;
  final EdgeInsets padding;

  const UIOutlineSearchBox({
    super.key,
    this.onSearch,
    this.onReset,
    this.padding = EdgeInsets.zero,
  });

  @override
  State<UIOutlineSearchBox> createState() => _UIOutlineSearchBoxState();
}

class _UIOutlineSearchBoxState extends State<UIOutlineSearchBox> {
  final TextEditingController _controller = TextEditingController();
  bool _hasActiveQuery = false; // đang ở trạng thái đã search hay chưa

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleSearch() {
    final text = _controller.text.trim();
    if (text.isNotEmpty) {
      widget.onSearch?.call(text);
      setState(() => _hasActiveQuery = true);
    }
  }

  void _handleReset() {
    _controller.clear();
    widget.onReset?.call();
    setState(() => _hasActiveQuery = false);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: widget.padding,
      height: UISizes.height.h48,
      width: double.infinity,
      alignment: Alignment.centerLeft,
      decoration: BoxDecoration(
        color: UIColors.white,
        borderRadius: BorderRadius.circular(UISizes.height.h24),
        border: Border.all(color: UIColors.enableBorder),
        boxShadow: [
          BoxShadow(
            color: UIColors.black.withOpacity(0.04),
            blurRadius: UISizes.square.r8,
            spreadRadius: 0,
          )
        ],
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: UISizes.width.w12),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: _controller,
                textInputAction: TextInputAction.search,
                onSubmitted: (_) => _handleSearch(),
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: context.search,
                  isDense: true,
                  hintStyle: TextStyle(
                    fontFamily: UIFonts.gilroy,
                    fontSize: UISizes.font.sp14,
                    fontWeight: FontWeight.w300,
                    fontStyle: FontStyle.normal,
                    color: UIColors.hint,
                    height: 4 / 3,
                  ),
                ),
                style: TextStyle(
                  fontFamily: UIFonts.gilroy,
                  fontSize: UISizes.font.sp14,
                  fontWeight: FontWeight.w400,
                  fontStyle: FontStyle.normal,
                  color: UIColors.text,
                  height: 4 / 3,
                ),
              ),
            ),
            GestureDetector(
              onTap: _hasActiveQuery ? _handleReset : _handleSearch,
              child: _hasActiveQuery
                  ? Icon(
                Icons.close,
                size: UISizes.square.r20,
                color: UIColors.title,
              )
                  : SvgPicture.asset(
                UISvgs.searchSvg,
                height: UISizes.square.r20,
                width: UISizes.square.r20,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
