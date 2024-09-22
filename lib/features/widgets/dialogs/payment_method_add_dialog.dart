part of 'dialogs.dart';

class PaymentMethodAddDialog extends BaseDialog {
  @override
  Widget headerBuilder(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            UIText(
              title: context.addNewPaymentMethod,
              titleSize: UISizes.font.sp16,
              fontWeight: FontWeight.w600,
              titleColor: UIColors.text,
            ),
            const Spacer(),
            GestureDetector(
              onTap: () {
                context.router.popForced();
              },
              child: SvgPicture.asset(UISvgs.closeSvg),
            ),
          ],
        ),
        SizedBox(height: UISizes.height.h16),
        Divider(color: UIColors.enableBorder, height: UISizes.height.h1),
      ],
    );
  }

  @override
  Widget contentBuilder(BuildContext context) {
    return FlexibleScrollView(
      child: Container(
        decoration: BoxDecoration(color: UIColors.white),
        margin: EdgeInsets.only(top: UISizes.height.h16),
        padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
        child: Wrap(
          runSpacing: UISizes.height.h16,
          children: [
            Wrap(
              runSpacing: UISizes.height.h8,
              children: [
                UIText(
                  title: context.choosePaymentMethod,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                ),
                UISelectField(),
              ],
            ),
            Wrap(
              runSpacing: UISizes.height.h8,
              children: [
                UIText(
                  title: context.bank,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                ),
                UISelectField(),
              ],
            ),
            Wrap(
              runSpacing: UISizes.height.h8,
              children: [
                UIText(
                  title: context.cardholderName,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                ),
                UITextField(),
              ],
            ),
            Wrap(
              runSpacing: UISizes.height.h8,
              children: [
                UIText(
                  title: context.cardAccountNumber,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                ),
                UITextField(),
              ],
            ),
            Row(
              children: [
                CustomSwitch(
                  value: true,
                  onChanged: (newValue) {
                    // Handle switch change
                  },
                  width: UISizes.square.r40,
                  height: UISizes.square.r24,
                  activeColor: UIColors.primary,
                  inactiveColor: Colors.grey,
                ),
                SizedBox(width: UISizes.square.r8),
                UIText(
                  title: "Đặt làm tài khoản thanh toán mặc định",
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                  titleSize: UISizes.font.sp14,
                ),
              ],
            ),
            Container(
              margin: EdgeInsets.only(top: UISizes.height.h8),
              child: UIFullFillButton(
                onPressed: () {},
                isFullWidth: true,
                backgroundColor: UIColors.primary,
                child: UIText(
                  title: context.confirm,
                  titleColor: UIColors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
