import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/buttons/app_button_style.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/common/flexible_scroll_view.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/textfields/textfields.dart';

@RoutePage()
class ProfileEditAddressScreen extends StatefulWidget {
  const ProfileEditAddressScreen({super.key});

  @override
  State<ProfileEditAddressScreen> createState() =>
      _ProfileEditAddressScreenState();
}

class _ProfileEditAddressScreenState extends State<ProfileEditAddressScreen> {
  @override
  Widget build(BuildContext context) {
    return BaseView(
      header: BackTitleHeader(title: context.addNewAddress),
      body: FlexibleScrollView(
        padding: EdgeInsets.all(UISizes.square.r16),
        child: Column(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UIText(
                  title: context.fullName,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                ),
                SizedBox(height: UISizes.square.r8),
                UITextField(),
              ],
            ),
            SizedBox(height: UISizes.square.r16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UIText(
                  title: context.phoneNumber,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                ),
                SizedBox(height: UISizes.square.r8),
                UITextField(),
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
                        title: context.provinceOrCity,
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
                        title: context.districtOrCounty,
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
                        title:  context.specificAddress,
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
            Row(
              children: [
                Flexible(
                  child: UIOutlinedButton(
                    onPressed: () {
                      AddressDeleteConfirmDialog()
                        ..initialize(context: context)
                        ..show();
                    },
                    isFullWidth: true,
                    style: AppButtonStyle.cancelOutlineButtonStyle,
                    child: UIText(
                      title: context.deleteAddress,
                      titleColor: UIColors.red500,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                SizedBox(width: UISizes.square.r16),
                Flexible(
                  child: UIFullFillButton(
                    onPressed: () {},
                    isFullWidth: true,
                    backgroundColor: UIColors.primary,
                    child: UIText(
                      title: context.saveEdit,
                      titleColor: UIColors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
