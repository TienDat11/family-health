import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/enums/enums.dart';
import 'package:glasses/features/pages/signup/signup_screen_mixin.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/labels/ui_required_text.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/textfields/textfields.dart';

@RoutePage()
class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

/// ID: LOGIN_B3.DANG KI _ CLIENT
/// AUTHOR: CAML
/// DATE: 14/08/2024
class _SignUpScreenState extends State<SignUpScreen> with SignUpScreenMixin {
  @override
  Widget build(BuildContext context) {
    return BaseView(
      body: SingleChildScrollView(
        physics: const ClampingScrollPhysics(),
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
        child: Column(
          children: [
            SvgPicture.asset(
              UISvgs.bannerHeaderSvg,
              width: MediaQuery.of(context).size.width,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
              child: _buildSignUpForm(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSignUpForm() {
    return Column(
      children: [
        UIText(
          title: context.registration,
          titleColor: UIColors.primary,
          titleSize: UISizes.font.sp18,
          fontWeight: FontWeight.w700,
        ),
        SizedBox(height: UISizes.height.h16),
        Wrap(
          runSpacing: UISizes.height.h8,
          children: [
            UIRequiredText(
              title: context.fullName,
              titleColor: UIColors.title,
              fontWeight: FontWeight.w400,
            ),
            const UITextField(),
          ],
        ),
        SizedBox(height: UISizes.height.h16),
        Wrap(
          runSpacing: UISizes.height.h8,
          children: [
            UIRequiredText(
              title: context.phoneNumber,
              titleColor: UIColors.title,
              fontWeight: FontWeight.w400,
            ),
            const UITextField(),
          ],
        ),
        SizedBox(height: UISizes.height.h16),
        Wrap(
          runSpacing: UISizes.height.h8,
          children: [
            UIText(
              title: context.email,
              titleColor: UIColors.title,
              fontWeight: FontWeight.w400,
            ),
            const UITextField(),
          ],
        ),
        SizedBox(height: UISizes.height.h16),
        Wrap(
          runSpacing: UISizes.height.h8,
          children: [
            UIRequiredText(
              title: context.password,
              titleColor: UIColors.title,
              fontWeight: FontWeight.w400,
            ),
            const UISecureField(),
          ],
        ),
        SizedBox(height: UISizes.height.h16),
        Wrap(
          runSpacing: UISizes.height.h8,
          children: [
            UIRequiredText(
              title: context.confirmPassword,
              titleColor: UIColors.title,
              fontWeight: FontWeight.w400,
            ),
            const UISecureField(),
          ],
        ),
        SizedBox(height: UISizes.height.h16),
        Wrap(
          runSpacing: UISizes.height.h8,
          children: [
            UIText(
              title: context.referralCode,
              titleColor: UIColors.title,
              fontWeight: FontWeight.w400,
            ),
            const UITextField(),
          ],
        ),
        SizedBox(height: UISizes.height.h32),
        UIFullFillButton(
          onPressed: onRegister,
          isFullWidth: true,
          backgroundColor: UIColors.primary,
          child: UIText(
            title: context.register,
            titleColor: UIColors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: UISizes.height.h4),
        Wrap(
          spacing: UISizes.width.w4,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            UIText(
              title: context.alreadyHaveAnAccount,
              titleColor: UIColors.text,
              fontWeight: FontWeight.w400,
            ),
            GestureDetector(
              onTap: onSignInNowPressed,
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: UISizes.height.h8),
                child: UIText(
                  title: context.signInNow,
                  titleColor: UIColors.primaryColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  @override
  Future<void> onRegister() {
    context.replaceRoute(EnterOTPRoute(screenType: OTPScreenType.registration));
    return Future.value();
  }

  @override
  void onSignInNowPressed() {
    context.replaceRoute(const SignInRoute());
  }
}
