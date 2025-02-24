part of 'dialogs.dart';

class ChangeCurrentAddressDialog extends BaseDialog {
  @override
  Widget headerBuilder(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            UIText(
              title: context.changeCurrentAddress,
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
    return FlexibleScrollView(
      child: Container(
        decoration: BoxDecoration(color: UIColors.white),
        margin: EdgeInsets.only(top: UISizes.height.h16),
        padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
        child: Column(
          children: [
            Row(
              children: [
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      UIText(
                        title:context.provinceOrCity,
                        titleColor: UIColors.title,
                        fontWeight: FontWeight.w400,
                      ),
                      SizedBox(height: UISizes.square.r8),
                      UISelectField(),
                    ],
                  ),
                ),
                SizedBox(width: UISizes.square.r16),
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      UIText(
                        title:context.districtOrCounty,
                        titleColor: UIColors.title,
                        fontWeight: FontWeight.w400,
                      ),
                      SizedBox(height: UISizes.square.r8),
                      UISelectField(),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: UISizes.square.r16),
            Row(
              children: [
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      UIText(
                        title: context.wardOrCommune,
                        titleColor: UIColors.title,
                        fontWeight: FontWeight.w400,
                      ),
                      SizedBox(height: UISizes.square.r8),
                      UISelectField(),
                    ],
                  ),
                ),
                SizedBox(width: UISizes.square.r16),
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      UIText(
                        title: context.specificAddress,
                        titleColor: UIColors.title,
                        fontWeight: FontWeight.w400,
                      ),
                      SizedBox(height: UISizes.square.r8),
                      UITextField(),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: UISizes.square.r16),
            Row(
              children: [
                CustomSwitch(
                  value: true,
                  onChanged: (newValue) {
                    // Handle switch change
                  },
                  width: UISizes.square.r40,
                  height: UISizes.square.r24,
                  activeColor: UIColors.primary,
                  inactiveColor: Colors.grey,
                ),
                SizedBox(width: UISizes.square.r8),
                UIText(
                  title: context.setAsDefaultAddress,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                  titleSize: UISizes.font.sp14,
                ),
              ],
            ),
            SizedBox(height: UISizes.square.r28),
            UIFullFillButton(
              onPressed: () {
                context.router.popForced();
              },
              isFullWidth: true,
              backgroundColor: UIColors.primary,
              child: UIText(
                title: context.confirm,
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
