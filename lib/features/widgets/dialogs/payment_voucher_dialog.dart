part of 'dialogs.dart';

mixin PaymentVoucherDialogDelegate {
  void onChoose();
}

class PaymentVoucherDialog extends BaseDialog {
  PaymentVoucherDialogDelegate? delegate;

  @override
  Widget headerBuilder(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            UIText(
               title: context.voucherText(context.voucher),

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
          VoucherChoosenItem.discount(
            onChoose: delegate?.onChoose,
            onDetailInfo: onDetailInfo,
          ),
          VoucherChoosenItem.lucky(
            onChoose: delegate?.onChoose,
            onDetailInfo: onDetailInfo,
          ),
          VoucherChoosenItem.preorder(
            onChoose: delegate?.onChoose,
            onDetailInfo: onDetailInfo,
          ),
          VoucherChoosenItem.free(
            onChoose: delegate?.onChoose,
            onDetailInfo: onDetailInfo,
          ),
        ],
      ),
    );
  }

  void onDetailInfo() {
    VoucherDetailDialog()
      ..initialize(context: contextParent)
      ..show();
  }
}
