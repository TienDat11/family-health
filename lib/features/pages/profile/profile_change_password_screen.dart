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
class ProfileChangePasswordScreen extends StatefulWidget {
  const ProfileChangePasswordScreen({super.key});

  @override
  State<ProfileChangePasswordScreen> createState() =>
      _ProfileChangePasswordScreenState();
}

class _ProfileChangePasswordScreenState
    extends State<ProfileChangePasswordScreen> {
  @override
  Widget build(BuildContext context) {
    return BaseView(
      header: BackTitleHeader(title: context.password),
      body: FlexibleScrollView(
        padding: EdgeInsets.all(UISizes.square.r16),
        child: Wrap(
          runSpacing: UISizes.square.r16,
          children: [
            Wrap(
              runSpacing: UISizes.square.r8,
              children: [
                UIText(
                  title: "Mật khẩu hiện tại",
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                  titleSize: UISizes.font.sp14,
                ),
                UISecureField(),
              ],
            ),
            Wrap(
              runSpacing: UISizes.square.r8,
              children: [
                UIText(
                  title: context.newPassword,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                  titleSize: UISizes.font.sp14,
                ),
                UISecureField(),
              ],
            ),
            Wrap(
              runSpacing: UISizes.square.r8,
              children: [
                UIText(
                  title: context.confirmPassword,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                  titleSize: UISizes.font.sp14,
                ),
                UISecureField(),
              ],
            ),
            Container(
              margin: EdgeInsets.only(top: UISizes.square.r8),
              child: UIFullFillButton(
                onPressed: () {
                  ProfileChangePasswordFailureDialog()
                    ..initialize(context: context)
                    ..show();
                },
                isFullWidth: true,
                isEnabled: true,
                backgroundColor: UIColors.primary,
                child: UIText(
                  title: context.save,
                  titleColor: UIColors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
