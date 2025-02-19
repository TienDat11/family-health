part of 'dialogs.dart';

mixin TechnicianCancelOngoingOrderDialogDelegate {
  void onRequestCancelOngoingOrder(OrderEntity entity);
}

class TechnicianCancelOngoingOrderDialog extends BaseDialog {
  final OrderEntity entity;
  TechnicianCancelOngoingOrderDialog({
    required this.entity,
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
              title: "Xác nhận",
              titleSize: UISizes.font.sp18,
              fontWeight: FontWeight.w700,
              titleColor: UIColors.dialogTitle,
            ),
            SizedBox(height: UISizes.height.h8),
            UIText(
              title:
                  "Bạn chắc chắn muốn huỷ đơn hàng này? Nếu hủy đơn hàng sẽ bị phạt!",
              titleColor: UIColors.title,
              titleSize: UISizes.font.sp14,
              fontWeight: FontWeight.w400,
              textAlign: TextAlign.center,
            ),
            UIRichText(
              title: "Huỷ đơn quá *3 lần/tháng* sẽ bị khoá tài khoản!",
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
                      delegate?.onRequestCancelOngoingOrder(entity);
                    },
                    style: AppButtonStyle.cancelOutlineButtonStyle,
                    isFullWidth: true,
                    child: UIText(
                      title: "Tiếp tục huỷ",
                      titleColor: UIColors.red500,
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
                    },
                    isFullWidth: true,
                    backgroundColor: UIColors.primary,
                    child: UIText(
                      title: "Quay lại",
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
