part of 'carts.dart';

class UICartPackageItem extends StatelessWidget {
  final ServiceEntity entity;
  final Function(CartItemEntity)? onEditPressed;

  const UICartPackageItem({
    super.key,
    this.onEditPressed,
    required this.entity,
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
                Expanded(
                  child: UIText(
                    title: entity.title.toUpperCase(),
                    titleColor: UIColors.white,
                    fontWeight: FontWeight.w600,
                    titleSize: UISizes.font.sp16,
                  ),
                ),
                SizedBox(width: UISizes.square.r4),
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
              final CartItemEntity item = entity.items.elementAt(idx);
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
                  child: UiCartPackageServiceItem(
                    entity: item as PackageServiceEntity,
                    onEditPressed: () {
                      onEditPressed?.call(item);
                    },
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
            itemCount: entity.items.length,
          ),
        ],
      ),
    );
  }
}
