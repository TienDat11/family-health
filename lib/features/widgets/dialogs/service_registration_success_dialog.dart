part of 'dialogs.dart';

mixin ServiceRegistrationSuccessDialogDelegate {
  void onRegistrationSuccessConfirm();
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
              title: context.succeed,
              titleSize: UISizes.font.sp18,
              fontWeight: FontWeight.w700,
              titleColor: UIColors.dialogTitle,
            ),
            SizedBox(height: UISizes.height.h16),
            UIRichText(
              title: context.systemRecorded,
              titleColor: UIColors.title,
              titleSize: UISizes.font.sp14,
              fontWeight: FontWeight.w400,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: UISizes.height.h32),
            UIFullFillButton(
              onPressed: () {
                context.router.popForced();
                delegate?.onRegistrationSuccessConfirm();
              },
              isFullWidth: true,
              backgroundColor: UIColors.primary,
              child: UIText(
                title: context.goToLoginPage,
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
