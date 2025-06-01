part of 'dialogs.dart';

class UserProfileDialog extends BaseDialog {
  final UserQrEntity entity;

  UserProfileDialog({required this.entity});

  @override
  Dialog build(BuildContext context) {
    return Dialog(
      clipBehavior: Clip.hardEdge,
      backgroundColor: UIColors.white,
      insetAnimationDuration: const Duration(milliseconds: 180),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(UISizes.square.r16),
      ),
      insetPadding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              UIColors.primary,
              UIColors.white,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        padding: EdgeInsets.all(UISizes.square.r16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: UIColors.white,
                    border: Border.all(color: UIColors.primary, width: 2),
                  ),
                  padding: EdgeInsets.all(UISizes.square.r4),
                  child: ClipOval(
                    clipBehavior: Clip.hardEdge,
                    child: SvgPicture.asset(
                      UISvgs.profileOffSvg,
                      height: UISizes.square.r88,
                      width: UISizes.square.r88,
                    ),
                  ),
                ),
                SizedBox(height: UISizes.height.h16),
                UIText(
                  title: entity.fullName,
                  titleColor: UIColors.text,
                  titleSize: UISizes.font.sp18,
                  fontWeight: FontWeight.w700,
                ),
                SizedBox(height: UISizes.height.h4),
                UIText(
                  title: entity.email,
                  titleColor: UIColors.text,
                  titleSize: UISizes.font.sp14,
                  fontWeight: FontWeight.w400,
                ),
              ],
            ),
            SizedBox(height: UISizes.height.h16),
            Wrap(
              runSpacing: UISizes.height.h16,
              children: [
                Row(
                  children: [
                    Expanded(child: UIText(title: "Mã giới thiệu")),
                    UIText(title: entity.referralCode),
                    SizedBox(width: UISizes.width.w8),
                    GestureDetector(
                      onTap: () {
                        Clipboard.setData(ClipboardData(
                          text: entity.referralCode,
                        )).then((_) {
                          ToastUtils.show(
                            context,
                            title: context.copySuccessful,
                            message:
                                "Mã giới thiệu (${entity.referralCode}) đã được sao chép!",
                            bgColor: UIColors.green300,
                            prColor: UIColors.green500,
                          );
                        });
                      },
                      child: SvgPicture.asset(UISvgs.clipboardsSvg),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(child: UIText(title: "Số điện thoại")),
                    UIText(title: entity.phoneNumber),
                  ],
                ),
                Row(
                  children: [
                    Expanded(child: UIText(title: "Giới tính")),
                    UIText(title: entity.phoneNumber),
                  ],
                ),
              ],
            ),
            SizedBox(height: UISizes.height.h28),
            UIFullFillButton(
              isFullWidth: true,
              onPressed: () {},
              backgroundColor: UIColors.primary,
              child: UIText(
                title: "Liên hệ ngay!",
                titleColor: UIColors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
