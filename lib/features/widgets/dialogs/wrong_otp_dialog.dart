part of 'dialogs.dart';

mixin WrongOtpDialogDelegate {
  void onDialogConfirmPressed();
}

class WrongOtpDialog extends BaseDialog {
  WrongOtpDialogDelegate? delegate;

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
              UISvgs.wrongSvg,
              height: UISizes.square.r64,
              width: UISizes.square.r64,
            ),
            SizedBox(height: UISizes.height.h16),
            UIText(
              title: context.wrongOTPCode,
              titleSize: UISizes.font.sp18,
              fontWeight: FontWeight.w700,
              titleColor: UIColors.dialogTitle,
            ),
            SizedBox(height: UISizes.height.h16),
            UIText(
              title: context.wrongOTPCodePleaseCheckAgain,
              titleColor: UIColors.title,
              titleSize: UISizes.font.sp14,
              fontWeight: FontWeight.w400,
            ),
            SizedBox(height: UISizes.height.h32),
            UIFullFillButton(
              onPressed: () {
                delegate?.onDialogConfirmPressed();
                context.router.popForced();
              },
              isFullWidth: true,
              backgroundColor: UIColors.primary,
              child: UIText(
                title: context.confirm,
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
