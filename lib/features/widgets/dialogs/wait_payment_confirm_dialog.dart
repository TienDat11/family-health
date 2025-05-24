part of 'dialogs.dart';

mixin WaitPaymentConfirmDialogDelegate {
  void onConfirmPressed();
}

class WaitPaymentConfirmDialog extends BaseDialog {
  final int totalPrice;
  final String technicianOrderCode;
  final String transactionDescription;
  WaitPaymentConfirmDialogDelegate? delegate;

  WaitPaymentConfirmDialog({
    required this.technicianOrderCode,
    required this.totalPrice,
    required this.transactionDescription,
  });

  @override
  Dialog build(BuildContext context) {
    return Dialog(
      backgroundColor: UIColors.white,
      insetAnimationDuration: const Duration(milliseconds: 180),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(UISizes.square.r16),
      ),
      insetPadding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
      child: Padding(
        padding: EdgeInsets.all(UISizes.square.r16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              UISvgs.warningSvg,
              height: UISizes.square.r64,
              width: UISizes.square.r64,
            ),
            SizedBox(height: UISizes.height.h16),
            UIText(
              title: context.confirmPayment,
              titleSize: UISizes.font.sp18,
              fontWeight: FontWeight.w700,
              titleColor: UIColors.dialogTitle,
            ),
            SizedBox(height: UISizes.height.h8),
            UIText(
              title: context.areYouSureYouWantToPayForThisOrder,
              titleColor: UIColors.title,
              titleSize: UISizes.font.sp14,
              fontWeight: FontWeight.w400,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: UISizes.height.h16),
            Row(
              children: [
                UIText(
                  title: "Mã đơn hàng",
                  titleColor: UIColors.title,
                  titleSize: UISizes.font.sp14,
                  fontWeight: FontWeight.w400,
                  textAlign: TextAlign.center,
                ),
                const Spacer(),
                SizedBox(width: UISizes.square.r8),
                UIText(
                  title: "#$technicianOrderCode",
                  titleColor: UIColors.red500,
                  titleSize: UISizes.font.sp14,
                  fontWeight: FontWeight.w700,
                ),
              ],
            ),
            SizedBox(height: UISizes.height.h16),
            Row(
              children: [
                UIText(
                  title: context.totalPrice,
                  titleColor: UIColors.title,
                  titleSize: UISizes.font.sp14,
                  fontWeight: FontWeight.w400,
                  textAlign: TextAlign.center,
                ),
                const Spacer(),
                SizedBox(width: UISizes.square.r8),
                UIText(
                  title: context.vnd(MoneyUtils.getServiceMoney(
                    price: totalPrice,
                    discount: 0,
                  )),
                  titleColor: UIColors.primaryColor,
                  titleSize: UISizes.font.sp18,
                  fontWeight: FontWeight.w700,
                ),
              ],
            ),
            SizedBox(height: UISizes.height.h16),
            Row(
              children: [
                UIText(
                  title: "Nội dung",
                  titleColor: UIColors.title,
                  titleSize: UISizes.font.sp14,
                  fontWeight: FontWeight.w400,
                  textAlign: TextAlign.center,
                ),
                const Spacer(),
                SizedBox(width: UISizes.square.r8),
                UIText(
                  title: transactionDescription,
                  titleColor: UIColors.primary,
                  titleSize: UISizes.font.sp14,
                  fontWeight: FontWeight.w600,
                ),
              ],
            ),
            SizedBox(height: UISizes.height.h16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UIText(
                  title: context.paymentMethod,
                  titleColor: UIColors.title,
                  titleSize: UISizes.font.sp14,
                  fontWeight: FontWeight.w400,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: UISizes.height.h8),
                const PaymentMethodWallet(),
              ],
            ),
            SizedBox(height: UISizes.height.h32),
            Row(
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
                SizedBox(width: UISizes.width.w16),
                Flexible(
                  child: UIFullFillButton(
                    onPressed: () {
                      context.router.popForced();
                      delegate?.onConfirmPressed();
                    },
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
            )
          ],
        ),
      ),
    );
  }
}
