part of 'payment_method_item_widget.dart';

class PaymentMethodMomo extends StatelessWidget {
  final bool? isSelected;
  final OnRadioButtonChanged? onChanged;
  const PaymentMethodMomo({super.key, this.isSelected, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: UIColors.white,
        border: Border(
          bottom: BorderSide(width: 1.0, color: UIColors.enableBorder),
        ),
      ),
      padding: EdgeInsets.all(UISizes.square.r16),
      child: Row(
        children: [
          UIRadioButton(isSelected: isSelected!, onChanged: onChanged),
          SizedBox(width: UISizes.square.r12),
          Image.asset(UIImages.momo),
          SizedBox(width: UISizes.square.r12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Expanded(
                      child: UIText(
                        title: "0988998799",
                        titleColor: UIColors.text,
                        fontWeight: FontWeight.w600,
                        titleSize: UISizes.font.sp14,
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(left: UISizes.square.r8),
                      child: SvgPicture.asset(
                        UISvgs.editSvg,
                        colorFilter: ColorFilter.mode(
                          UIColors.text,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: UISizes.square.r8),
                UIText(
                  title: "Thu Duyên Nguyễn",
                  titleColor: UIColors.text,
                  fontWeight: FontWeight.w400,
                  titleSize: UISizes.font.sp14,
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
