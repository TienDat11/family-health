part of 'carts.dart';

mixin UICartComboItemInterface {
  void onEditPressed();
}

class UiCartComboItem extends StatelessWidget {
  final ComboEntity entity;
  final Function(CartItemEntity)? onEditPressed;

  const UiCartComboItem({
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
            decoration: BoxDecoration(color: UIColors.green500),
            child: Row(
              children: [
                UICheckboxButton(
                  isSelected: true,
                  color: UIColors.white,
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
              return Padding(
                padding: EdgeInsets.all(UISizes.square.r12),
                child: UiCartComboServiceItem(
                  onEditPressed: () {
                    // onEditPressed?.call(entity);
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
            itemCount: 3,
          ),
        ],
      ),
    );
  }
}
