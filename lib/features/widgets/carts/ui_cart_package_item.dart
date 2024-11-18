part of 'carts.dart';

class UICartPackageItem extends StatelessWidget {
  final CartEntity entity;
  final Function(CartItemEntity)? onEditPressed;
  final Function(CartEntity)? onDeletePressed;
  final Function(CartEntity, CartItemEntity)? onDeleteItemPressed;
  final Function(CartEntity, bool) onSelected;
  final Function(CartItemEntity, bool) onItemSelected;

  const UICartPackageItem({
    super.key,
    this.onEditPressed,
    this.onDeletePressed,
    this.onDeleteItemPressed,
    required this.entity,
    required this.onSelected,
    required this.onItemSelected,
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
                  isSelected: entity.items.every((e) => e.isSelected),
                  color: entity.items.every((e) => e.isEnabled)
                      ? UIColors.white
                      : UIColors.gray400,
                  onChanged: (bool newVal) {
                    if (!entity.items.every((e) => e.isEnabled)) {
                      return;
                    }
                    onSelected.call(entity, newVal);
                  },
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
                  onTap: () {
                    onDeletePressed?.call(entity);
                  },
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
                key: ObjectKey(item.id),
                trailingActions: [
                  SwipeAction(
                    title: "Xoá",
                    style: TextStyle(
                      fontSize: UISizes.font.sp14,
                      color: UIColors.white,
                      fontWeight: FontWeight.w600,
                    ),
                    onTap: (CompletionHandler handler) async {
                      onDeleteItemPressed?.call(entity, item);
                    },
                    color: UIColors.red500,
                  )
                ],
                child: Padding(
                  padding: EdgeInsets.all(UISizes.square.r12),
                  child: UiCartPackageServiceItem(
                    entity: item,
                    onEditPressed: () {
                      onEditPressed?.call(item);
                    },
                    onItemSelected: onItemSelected,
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
