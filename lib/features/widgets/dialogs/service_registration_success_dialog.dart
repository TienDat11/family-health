part of 'dialogs.dart';

mixin ServiceRegistrationSuccessDialogDelegate {
  void onConfirm();
}

class ServiceRegistrationSuccessDialog extends BaseDialog {
  ServiceRegistrationSuccessDialogDelegate? delegate;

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
              UISvgs.succeedSvg,
              height: UISizes.square.r64,
              width: UISizes.square.r64,
            ),
            SizedBox(height: UISizes.height.h16),
            UIText(
              title: "Thành công",
              titleSize: UISizes.font.sp18,
              fontWeight: FontWeight.w700,
              titleColor: UIColors.dialogTitle,
            ),
            SizedBox(height: UISizes.height.h16),
            UIRichText(
              title:
                  "Hệ thống đã ghi nhận đơn đăng ký làm Kỹ thuật viên của bạn. Chúng tôi sẽ kiểm tra và phản hồi đến bạn trong thời gian sớm nhất!\n Mọi chi tiết vui lòng liên hệ hotline:\n*0989 898709*",
              titleColor: UIColors.title,
              titleSize: UISizes.font.sp14,
              fontWeight: FontWeight.w400,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: UISizes.height.h32),
            UIFullFillButton(
              onPressed: () {
                context.router.popForced();
                delegate?.onConfirm();
              },
              isFullWidth: true,
              backgroundColor: UIColors.primary,
              child: UIText(
                title: "Về trang Đăng nhập",
                titleColor: UIColors.white,
                fontWeight: FontWeight.w500,
              ),
            )
          ],
        ),
      ),
    );
  }
}
