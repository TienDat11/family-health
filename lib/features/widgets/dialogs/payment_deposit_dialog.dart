part of 'dialogs.dart';

mixin PaymentDepositDialogDelegate {
  void onDepositPayment();
}

class PaymentDepositDialog extends BaseDialog {
  PaymentDepositDialogDelegate? delegate;

  @override
  Widget headerBuilder(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            UIText(
              title: "Thanh toán cọc",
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
    return Container(
      margin: EdgeInsets.only(top: UISizes.height.h16),
      padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
      child: Wrap(
        runSpacing: UISizes.square.r16,
        children: [
          UIText(
            title:
                "Vui lòng thanh toán một phần tiền cọc cho Đơn hàng đặt trước!",
            titleSize: UISizes.font.sp14,
            fontWeight: FontWeight.w400,
            titleColor: UIColors.text,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UIText(
                title: "Số tiền cần thanh toán:",
                titleSize: UISizes.font.sp14,
                fontWeight: FontWeight.w400,
                titleColor: UIColors.title,
              ),
              SizedBox(height: UISizes.height.h4),
              UIText(
                title: context.vnd("200.000"),
                titleSize: UISizes.font.sp20,
                fontWeight: FontWeight.w700,
                titleColor: UIColors.primary,
              ),
              SizedBox(height: UISizes.height.h12),
              Divider(
                color: UIColors.enableBorder,
                height: UISizes.height.h1,
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UIText(
                title: "Chọn hình thức thanh toán",
                titleSize: UISizes.font.sp14,
                fontWeight: FontWeight.w600,
                titleColor: UIColors.text,
              ),
              SizedBox(height: UISizes.height.h16),
              const PaymentMethodItemWidget(method: PaymentMethod.techcombank),
              const PaymentMethodItemWidget.wallet(),
              const PaymentMethodItemWidget.momo(),
              const PaymentMethodItemWidget.credit(),
            ],
          ),
          Container(
            margin: EdgeInsets.only(top: UISizes.height.h8),
            child: Row(
              children: [
                Flexible(
                  child: UIOutlinedButton(
                    onPressed: () {
                      context.router.popForced();
                    },
                    style: AppButtonStyle.primaryOutlineButtonStyle,
                    isFullWidth: true,
                    child: UIText(
                      title: context.comeBack,
                      titleColor: UIColors.primary,
                      titleSize: UISizes.font.sp12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                SizedBox(width: UISizes.square.r16),
                Flexible(
                  child: UIFullFillButton(
                    onPressed: () {
                      delegate?.onDepositPayment();
                      context.router.popForced();
                    },
                    isFullWidth: true,
                    backgroundColor: UIColors.primary,
                    child: UIText(
                      title: context.pay,
                      titleColor: UIColors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
