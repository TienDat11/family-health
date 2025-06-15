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
              UIColors.white,
              UIColors.white,
              UIColors.white,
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
                _getProfileAvatar(),
                SizedBox(height: UISizes.height.h16),
                UIText(
                  title: entity.fullName,
                  titleColor: UIColors.text,
                  titleSize: UISizes.font.sp18,
                  fontWeight: FontWeight.w700,
                ),
                SizedBox(height: UISizes.height.h4),
                UIText(
                  title: UserType.fromValue(entity.role).localized(context),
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
                    Expanded(
                      child: UIText(
                        title: "Mã giới thiệu",
                        titleColor: UIColors.title,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    UIText(
                      title: entity.referralCode,
                      titleColor: UIColors.text,
                      titleSize: UISizes.font.sp14,
                      fontWeight: FontWeight.w400,
                    ),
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
                    Expanded(
                      child: UIText(
                        title: "Email",
                        titleColor: UIColors.title,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    UIText(
                      title: entity.email,
                      titleColor: UIColors.text,
                      titleSize: UISizes.font.sp14,
                      fontWeight: FontWeight.w400,
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      child: UIText(
                        title: "Số điện thoại",
                        titleColor: UIColors.title,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    UIText(
                      title: entity.phoneNumber,
                      titleColor: UIColors.text,
                      titleSize: UISizes.font.sp14,
                      fontWeight: FontWeight.w400,
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      child: UIText(
                        title: "Giới tính",
                        titleColor: UIColors.title,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    UIText(
                      title: Gender.parse(entity.gender).localized(context),
                      titleColor: UIColors.text,
                      titleSize: UISizes.font.sp14,
                      fontWeight: FontWeight.w400,
                    ),
                  ],
                ),
                if (entity.role == UserType.technician.value) ...[
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      UIText(
                        title: "Chuyên ngành",
                        titleColor: UIColors.title,
                        fontWeight: FontWeight.w400,
                      ),
                      SizedBox(height: UISizes.height.h8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: entity.services.map((e) {
                          return Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: UISizes.height.h2,
                            ),
                            child: Row(
                              children: [
                                const UICheckboxButton(isSelected: true),
                                SizedBox(width: UISizes.width.w4),
                                UIText(
                                  title: e.toUpperCase(),
                                  titleColor: UIColors.text,
                                  titleSize: UISizes.font.sp14,
                                  fontWeight: FontWeight.w400,
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ],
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

  Widget _getProfileAvatar() {
    if (entity.avatar.isNullOrEmpty) {
      return Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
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
      );
    }
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: UIColors.primary, width: 2),
      ),
      padding: EdgeInsets.all(UISizes.square.r4),
      child: ClipOval(
        clipBehavior: Clip.hardEdge,
        child: BorderImage.network(
          heightImage: UISizes.square.r88,
          widthImage: UISizes.square.r88,
          url: entity.avatar,
        ),
      ),
    );
  }
}
