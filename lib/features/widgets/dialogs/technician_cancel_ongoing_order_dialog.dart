part of 'dialogs.dart';

mixin TechnicianCancelOngoingOrderDialogDelegate {
  void onRequestCancelOngoingOrder({
    required String technicalOrderId,
    required String orderId,
  });
}

class TechnicianCancelOngoingOrderDialog extends BaseDialog {
  final String technicalOrderId;
  final String orderId;
  TechnicianCancelOngoingOrderDialog({
    required this.technicalOrderId,
    required this.orderId,
  });

  TechnicianCancelOngoingOrderDialogDelegate? delegate;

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
              title: context.confirm,
              titleSize: UISizes.font.sp18,
              fontWeight: FontWeight.w700,
              titleColor: UIColors.dialogTitle,
            ),
            SizedBox(height: UISizes.height.h8),
            UIText(
              title: context.confirmOrderCancellationWithPenalty,
              titleColor: UIColors.title,
              titleSize: UISizes.font.sp14,
              fontWeight: FontWeight.w400,
              textAlign: TextAlign.center,
            ),
            UIRichText(
              title: context.orderCancellationLimitWarning,
              titleColor: UIColors.red500,
              titleSize: UISizes.font.sp14,
              fontWeight: FontWeight.w400,
              textAlign: TextAlign.center,
              fontStyle: FontStyle.italic,
            ),
            SizedBox(height: UISizes.height.h32),
            Row(
              children: [
                Flexible(
                  child: UIOutlinedButton(
                    onPressed: () {
                      context.router.popForced();
                    },
                    isFullWidth: true,
                    style: AppButtonStyle.primaryOutlineButtonStyle,
                    child: UIText(
                      title: context.goBack,
                      titleColor: UIColors.primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                SizedBox(width: UISizes.width.w16),
                Flexible(
                  child: UIFullFillButton(
                    onPressed: () {
                      context.router.popForced();
                      delegate?.onRequestCancelOngoingOrder(
                        technicalOrderId: technicalOrderId,
                        orderId: orderId,
                      );
                    },
                    isFullWidth: true,
                    backgroundColor: UIColors.red500,
                    child: UIText(
                      title: context.continueCancelOrder,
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
