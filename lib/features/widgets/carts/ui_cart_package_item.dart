part of 'carts.dart';

class UICartPackageItem extends StatelessWidget {
  final CartEntity entity;
  final Function(CartItemEntity)? onOptionEditPressed;
  final Function(CartItemEntity)? onEditPressed;
  final Function(CartEntity)? onDeletePressed;
  final Function(CartEntity, CartItemEntity, CartItemOptionEntity)?
      onDeleteItemPressed;
  final Function(CartEntity, bool) onSelected;
  final Function(CartItemEntity, CartItemOptionEntity, bool) onItemSelected;

  const UICartPackageItem({
    super.key,
    this.onOptionEditPressed,
    this.onEditPressed,
    this.onDeletePressed,
    this.onDeleteItemPressed,
    required this.entity,
    required this.onSelected,
    required this.onItemSelected,
  });

  @override
  Widget build(BuildContext context) {
    final ops = entity.items.expand((e) => e.selectedOptions);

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
                  isSelected:
                      ops.isEmpty ? false : ops.every((e) => e.isSelected),
                  color: (ops.isNotEmpty && ops.every((e) => e.isEnabled))
                      ? UIColors.white
                      : UIColors.gray400,
                  onChanged: (bool newVal) {
                    if (!(ops.isNotEmpty && ops.every((e) => e.isEnabled))) {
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
              return Padding(
                padding: EdgeInsets.all(UISizes.square.r12),
                child: UiCartPackageServiceItem(
                  entity: item,
                  onEditPressed: () {
                    onEditPressed?.call(item);
                  },
                  onOptionEditPressed: () {
                    onOptionEditPressed?.call(item);
                  },
                  onItemSelected: onItemSelected,
                  onDeleteItemPressed: (item, option) {
                    onDeleteItemPressed?.call(entity, item, option);
                  },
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
