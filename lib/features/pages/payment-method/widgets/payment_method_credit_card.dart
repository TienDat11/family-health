part of 'payment_method_item_widget.dart';

class PaymentMethodCreditCard extends StatelessWidget {
  final bool? isSelected;
  final OnRadioButtonChanged? onChanged;
  const PaymentMethodCreditCard({super.key, this.isSelected, this.onChanged});

  @override
  Widget build(BuildContext context) {
    if (isSelected == null) {
      return Row(
        children: [
          Image.asset(
            UIImages.creditCard,
            height: UISizes.square.r48,
            width: UISizes.square.r48,
          ),
          SizedBox(width: UISizes.square.r12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UIText(
                  title: "Chuyển khoản",
                  titleColor: UIColors.text,
                  fontWeight: FontWeight.w600,
                  titleSize: UISizes.font.sp14,
                ),
                SizedBox(height: UISizes.square.r8),
                UIText(
                  title: "Bằng tài khoản ngân hàng",
                  titleColor: UIColors.text,
                  fontWeight: FontWeight.w400,
                  titleSize: UISizes.font.sp14,
                ),
              ],
            ),
          )
        ],
      );
    }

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
          Image.asset(
            UIImages.creditCard,
            height: UISizes.square.r48,
            width: UISizes.square.r48,
          ),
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
                        title: "Chuyển khoản",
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
                  title: "Bằng tài khoản ngân hàng",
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
