part of 'dialogs.dart';

mixin ConfirmDeleteConversationDialogDelegate {
  void onDelete(String roomId);
}

class ConfirmDeleteConversationDialog extends BaseDialog {
  ConfirmDeleteConversationDialogDelegate? delegate;

  late String roomId;

  ConfirmDeleteConversationDialog({required this.roomId});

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
              title: context.confirmDeleteConversationTitle,
              titleSize: UISizes.font.sp18,
              fontWeight: FontWeight.w700,
              titleColor: UIColors.dialogTitle,
            ),
            SizedBox(height: UISizes.height.h16),
            UIText(
              title: context.confirmDeleteConversationDescription,
              titleColor: UIColors.title,
              titleSize: UISizes.font.sp14,
              fontWeight: FontWeight.w400,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: UISizes.height.h32),
            Row(
              children: [
                Expanded(
                  child: UIOutlinedButton(
                    onPressed: () {
                      context.router.popForced(false);
                    },
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: UIColors.focusBorder),
                    ).merge(AppButtonStyle.outlinedButtonStyle),
                    child: UIText(
                      title: context.goBack,
                      titleColor: UIColors.focusBorder,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                SizedBox(width: UISizes.width.w16),
                Expanded(
                  child: UIFullFillButton(
                    onPressed: () {
                      context.router.popForced(true);
                      delegate?.onDelete(roomId);
                    },
                    isFullWidth: true,
                    backgroundColor: UIColors.red500,
                    child: UIText(
                      title: context.delete,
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
