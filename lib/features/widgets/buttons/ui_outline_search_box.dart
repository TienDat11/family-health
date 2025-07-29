part of 'buttons.dart';

class UIOutlineSearchBox extends StatelessWidget {
  final ValueChanged<String>? onSearch;

  const UIOutlineSearchBox({
    super.key,
    this.onSearch,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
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
      child: TextField(
        onChanged: onSearch,
        textAlignVertical: TextAlignVertical.center,
        decoration: InputDecoration(
          isDense: true,
          contentPadding: EdgeInsets.zero,
          hintText: context.search,
          hintStyle: TextStyle(
            fontStyle: FontStyle.italic,
            color: UIColors.hint,
            fontSize: UISizes.font.sp14,
            fontWeight: FontWeight.w300,
          ),
          prefixIcon: Padding(
            padding: EdgeInsetsDirectional.only(start: UISizes.width.w12, end: UISizes.width.w8),
            child: SvgPicture.asset(
              UISvgs.searchSvg,
              height: UISizes.square.r20,
              width: UISizes.square.r20,
            ),
          ),
          prefixIconConstraints: BoxConstraints(
            minWidth: UISizes.square.r20,
            minHeight: UISizes.height.h48,
          ),
          border: InputBorder.none,
        ),
      ),
    );
  }
}

