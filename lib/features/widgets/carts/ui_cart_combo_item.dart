part of 'carts.dart';

mixin UICartComboItemInterface {
  void onEditPressed();
}

class UiCartComboItem extends StatelessWidget {
  final CartEntity entity;
  final Function(CartItemEntity)? onEditPressed;
  final Function(CartEntity)? onDeletePressed;
  final Function(CartEntity, CartItemEntity)? onDeleteItemPressed;
  final Function(CartEntity, bool) onSelected;
  final Function(CartItemEntity, bool) onItemSelected;

  const UiCartComboItem({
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
            decoration: BoxDecoration(color: UIColors.green500),
            child: Row(
              children: [
                UICheckboxButton(
                  isSelected: entity.items.every((e) => e.isSelected),
                  color: UIColors.white,
                  onChanged: (bool newVal) {
                    onSelected.call(entity, newVal);
                  },
                ),
                SizedBox(width: UISizes.square.r12),
                UIText(
                  title: entity.title.toUpperCase(),
                  titleColor: UIColors.white,
                  fontWeight: FontWeight.w600,
                  titleSize: UISizes.font.sp16,
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () {
                    onDeletePressed?.call(entity);
                  },
                  child: SvgPicture.asset(UISvgs.deleteSvg),
                )
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.all(UISizes.square.r12),
            child: UiCartComboServiceItem(
              entity: entity,
              cartItem: entity.items.firstOrNull,
              onEditPressed: () {
                // onEditPressed?.call(entity);
              },
            ),
          )
        ],
      ),
    );
  }
}
