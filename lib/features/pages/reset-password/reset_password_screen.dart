import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/headers/back_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/textfields/textfields.dart';

mixin ResetPasswordInterface {
  Future<void> onPasswordChanged();
  void onChangeSuccess();
  void onChangeFailure();
}

@RoutePage()
class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen>
    with ResetPasswordInterface, SucceedResetPasswordDelegate {
  @override
  Widget build(BuildContext context) {
    return BaseView(
      resizeToAvoidBottomInset: false,
      header: const BackHeader(),
      body: Padding(
        padding: EdgeInsets.all(UISizes.square.r16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UIText(
              title: context.resetPassword,
              titleColor: UIColors.text,
              fontWeight: FontWeight.w700,
              titleSize: UISizes.font.sp20,
            ),
            SizedBox(height: UISizes.height.h24),
            UIText(
              title: context.pleaseReEnterTheNewPassword,
              titleColor: UIColors.title,
              fontWeight: FontWeight.w500,
              titleSize: UISizes.font.sp14,
            ),
            SizedBox(height: UISizes.height.h48),
            UIText(
              title: context.newPassword,
              titleColor: UIColors.title,
              fontWeight: FontWeight.w400,
              titleSize: UISizes.font.sp14,
            ),
            SizedBox(height: UISizes.height.h8),
            UISecureField(
              onChanged: (_) {},
            ),
            SizedBox(height: UISizes.height.h16),
            UIText(
              title: context.confirmPassword,
              titleColor: UIColors.title,
              fontWeight: FontWeight.w400,
              titleSize: UISizes.font.sp14,
            ),
            SizedBox(height: UISizes.height.h8),
            UISecureField(
              onChanged: (_) {},
            ),
            SizedBox(height: UISizes.height.h32),
            // BlocSelector<ForgotPasswordBloc, ForgotPasswordState, bool>(
            //   selector: (state) => state.isEnabled,
            //   builder: (_, isEnabled) {
            //     return UIFullFillButton(
            //       onPressed: onSubmit,
            //       isFullWidth: true,
            //       isEnabled: isEnabled,
            //       backgroundColor: UIColors.primary,
            //       child: UIText(
            //         title: context.sendYourInformation,
            //         titleColor: UIColors.white,
            //         fontWeight: FontWeight.w500,
            //       ),
            //     );
            //   },
            // )

            UIFullFillButton(
              onPressed: onPasswordChanged,
              isFullWidth: true,
              isEnabled: true,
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

  @override
  Future<void> onPasswordChanged() {
    onChangeSuccess();
    return Future.value();
  }

  @override
  void onChangeFailure() {}

  @override
  void onChangeSuccess() {
    SucceedResetPasswordDialog()
      ..initialize(context: context)
      ..delegate = this
      ..show();
  }

  @override
  void onDialogConfirmPressed() {
    context.router.replaceAll([
      const SignInRoute(),
    ]);
  }
}
