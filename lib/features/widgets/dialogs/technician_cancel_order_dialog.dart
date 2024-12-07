part of 'dialogs.dart';

mixin TechnicianCancelOrderDialogDelegate {
  void onRequestCancel(TechnicianOrderEntity entity);
}

class TechnicianCancelOrderDialog extends BaseDialog {
  final TechnicianOrderEntity entity;
  TechnicianCancelOrderDialog({
    required this.entity,
  });

  TechnicianCancelOrderDialogDelegate? delegate;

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
              title: "Xác nhận huỷ đơn",
              titleSize: UISizes.font.sp18,
              fontWeight: FontWeight.w700,
              titleColor: UIColors.dialogTitle,
            ),
            SizedBox(height: UISizes.height.h8),
            UIText(
              title: "Bạn chắc chắn muốn huỷ đơn hàng này? ",
              titleColor: UIColors.title,
              titleSize: UISizes.font.sp14,
              fontWeight: FontWeight.w400,
              textAlign: TextAlign.center,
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
                      title: context.goBack,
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
                      delegate?.onRequestCancel(entity);
                      context.router.popForced();
                    },
                    isFullWidth: true,
                    backgroundColor: UIColors.red500,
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
