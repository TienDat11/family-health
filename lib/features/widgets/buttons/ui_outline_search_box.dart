part of 'buttons.dart';

class UIOutlineSearchBox extends StatelessWidget {
  final VoidCallback? onSearch;
  final EdgeInsets padding;

  const UIOutlineSearchBox({
    super.key,
    this.onSearch,
    this.padding = EdgeInsets.zero,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onSearch,
      child: Container(
        margin: padding,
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
          child: Wrap(
            direction: Axis.horizontal,
            spacing: UISizes.width.w8,
            children: [
              SvgPicture.asset(
                UISvgs.searchSvg,
                height: UISizes.square.r20,
                width: UISizes.square.r20,
              ),
              UIText(
                title: context.search,
                fontStyle: FontStyle.italic,
                titleColor: UIColors.hint,
                titleSize: UISizes.font.sp14,
                fontWeight: FontWeight.w300,
              )
            ],
          ),
        ),
      ),
    );
  }
}
