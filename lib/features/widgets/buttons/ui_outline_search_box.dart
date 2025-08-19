part of 'buttons.dart';

class UIOutlineSearchBox extends StatefulWidget {
  final void Function(String value)? onSearch;
  final EdgeInsets padding;

  const UIOutlineSearchBox({
    super.key,
    this.onSearch,
    this.padding = EdgeInsets.zero,
  });

  @override
  State<UIOutlineSearchBox> createState() => _UIOutlineSearchBoxState();
}

class _UIOutlineSearchBoxState extends State<UIOutlineSearchBox> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleSearch() {
    final text = _controller.text.trim();
    if (text.isNotEmpty) {
      widget.onSearch?.call(text);
    }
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
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: context.search,
                  isDense: true,
                  hintStyle: const TextStyle(
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.w300,
                  ),
                ),
                onSubmitted: (_) => _handleSearch(),
              ),
            ),
            GestureDetector(
              onTap: _handleSearch,
              child: SvgPicture.asset(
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
