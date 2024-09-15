part of 'carts.dart';

mixin UICartPackageItemInterface {
  void onEditPressed();
}

class UICartPackageItem extends StatelessWidget {
  final VoidCallback? onEditPressed;

  const UICartPackageItem({
    super.key,
    this.onEditPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: UIColors.white,
        boxShadow: [
          BoxShadow(
            color: UIColors.black.withOpacity(0.04),
            blurRadius: UISizes.square.r12,
          ),
        ],
        borderRadius: BorderRadius.circular(UISizes.square.r12),
      ),
      clipBehavior: Clip.hardEdge,
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(UISizes.square.r12),
            decoration: BoxDecoration(color: UIColors.primaryColor),
            child: Row(
              children: [
                UICheckboxButton(
                  isSelected: true,
                  color: UIColors.white,
                ),
                SizedBox(width: UISizes.square.r12),
                UIText(
                  title: "Gói Affordable",
                  titleColor: UIColors.white,
                  fontWeight: FontWeight.w600,
                  titleSize: UISizes.font.sp16,
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () {},
                  child: SvgPicture.asset(UISvgs.deleteSvg),
                )
              ],
            ),
          ),
          ListView.separated(
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemBuilder: (_, idx) {
              return SwipeActionCell(
                backgroundColor: UIColors.white,
                key: ObjectKey(idx),
                trailingActions: [
                  SwipeAction(
                    title: "Xoá",
                    style: TextStyle(
                      fontSize: UISizes.font.sp14,
                      color: UIColors.white,
                      fontWeight: FontWeight.w600,
                    ),
                    onTap: (CompletionHandler handler) async {},
                    color: UIColors.red500,
                  )
                ],
                child: Padding(
                  padding: EdgeInsets.all(UISizes.square.r12),
                  child: UICartServiceItem(
                    onEditPressed: onEditPressed,
                  ),
                ),
              );
            },
            separatorBuilder: (_, __) {
              return Divider(
                color: UIColors.enableBorder,
                height: UISizes.height.h1,
              );
            },
            itemCount: 3,
          ),
        ],
      ),
    );
  }
}
