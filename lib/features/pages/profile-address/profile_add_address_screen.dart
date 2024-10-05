import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/common/flexible_scroll_view.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/textfields/textfields.dart';

@RoutePage()
class ProfileAddAddressScreen extends StatefulWidget {
  const ProfileAddAddressScreen({super.key});

  @override
  State<ProfileAddAddressScreen> createState() =>
      _ProfileAddAddressScreenState();
}

class _ProfileAddAddressScreenState extends State<ProfileAddAddressScreen> {
  @override
  Widget build(BuildContext context) {
    return BaseView(
      header: BackTitleHeader(title: context.addNewAddress),
      body: FlexibleScrollView(
        child: Container(
          decoration: BoxDecoration(color: UIColors.white),
          margin: EdgeInsets.only(top: UISizes.height.h16),
          padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
          child: SingleChildScrollView(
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
                Column(
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              UIText(
                                title: "Tỉnh/Thành phố",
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
                                title: "Quận/Huyện",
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
                  ],
                ),
                SizedBox(height: UISizes.square.r16),
                Column(
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              UIText(
                                title: "Phường/Xã",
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
                                title: "Địa chỉ cụ thể",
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
                      title: "Đặt làm địa chỉ mặc định",
                      titleColor: UIColors.title,
                      fontWeight: FontWeight.w400,
                      titleSize: UISizes.font.sp14,
                    ),
                  ],
                ),
                SizedBox(height: UISizes.square.r28),
                UIFullFillButton(
                  onPressed: () {},
                  isFullWidth: true,
                  backgroundColor: UIColors.primary,
                  child: UIText(
                    title: context.addNewConfirm,
                    titleColor: UIColors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
