import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/signin/bloc/signin_bloc.dart';
import 'package:glasses/features/pages/signin/signin_screen_mixin.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/textfields/textfields.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:glasses/shared/utils/string_utils.dart';

@RoutePage()
class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

/// ID: LOGIN_LOGIN
/// AUTHOR: CAML
/// DATE: 14/08/2024
class _SignInScreenState extends State<SignInScreen>
    with WidgetsBindingObserver, SignInScreenMixin {
  late SignInBloc _bloc;
  late TextEditingController _usernameController;
  late TextEditingController _passwordController;

  @override
  void initState() {
    _bloc = featureLocator.get<SignInBloc>();
    _usernameController = TextEditingController();
    _passwordController = TextEditingController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      body: SingleChildScrollView(
        child: Column(
          children: [
            SvgPicture.asset(
              UISvgs.bannerHeaderSvg,
              width: MediaQuery.of(context).size.width,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
              child: _buildSignInForm(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSignInForm() {
    return Column(
      children: [
        UIText(
          title: context.signIn,
          titleColor: UIColors.primary,
          titleSize: UISizes.font.sp18,
          fontWeight: FontWeight.w700,
        ),
        SizedBox(height: UISizes.height.h16),
        Wrap(
          runSpacing: UISizes.height.h8,
          children: [
            UIText(
              title: context.phoneNumber,
              titleColor: UIColors.title,
              fontWeight: FontWeight.w400,
            ),
            BlocSelector<SignInBloc, SignInState, String?>(
              selector: (state) => state.usernameMessage,
              builder: (_, errorMessage) {
                return UITextField(
                  controller: _usernameController,
                  validator: _onUsernameValidation,
                  errorMessage: errorMessage,
                );
              },
            ),
          ],
        ),
        SizedBox(height: UISizes.height.h16),
        Wrap(
          runSpacing: UISizes.height.h8,
          children: [
            UIText(
              title: context.password,
              titleColor: UIColors.title,
              fontWeight: FontWeight.w400,
            ),
            BlocSelector<SignInBloc, SignInState, String?>(
              selector: (state) => state.passwordMessage,
              builder: (_, errorMessage) {
                return UISecureField(
                  controller: _passwordController,
                  validator: _onPasswordValidation,
                  errorMessage: errorMessage,
                );
              },
            ),
          ],
        ),
        BlocSelector<SignInBloc, SignInState, String?>(
          selector: (state) => state.errorMessage,
          builder: (_, errorMessage) {
            if (errorMessage.isNullOrEmpty) return const SizedBox.shrink();
            return Container(
              padding: EdgeInsets.only(top: UISizes.height.h4),
              alignment: Alignment.centerLeft,
              child: UIText(
                title: errorMessage!,
                titleSize: UISizes.font.sp12,
                titleColor: UIColors.red500,
                fontStyle: FontStyle.italic,
              ),
            );
          },
        ),
        SizedBox(height: UISizes.height.h8),
        Container(
          alignment: Alignment.centerRight,
          child: GestureDetector(
            onTap: onForgotPasswordPressed,
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: UISizes.height.h8),
              child: UIText(
                title: context.forgotPassword,
                titleColor: UIColors.primaryColor,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ),
        SizedBox(height: UISizes.height.h40),
        BlocSelector<SignInBloc, SignInState, bool>(
          selector: (state) => state.isEnabled,
          builder: (_, isEnabled) {
            return UIFullFillButton(
              onPressed: onSignInWithCredentials,
              isFullWidth: true,
              isEnabled: isEnabled,
              backgroundColor: UIColors.primary,
              child: UIText(
                title: context.login,
                titleColor: UIColors.white,
                fontWeight: FontWeight.w500,
              ),
            );
          },
        ),
        SizedBox(height: UISizes.height.h4),
        Wrap(
          spacing: UISizes.width.w4,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            UIText(
              title: context.dontHaveAnAccount,
              titleColor: UIColors.text,
              fontWeight: FontWeight.w400,
            ),
            GestureDetector(
              onTap: onSignUpNowPressed,
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: UISizes.height.h8),
                child: UIText(
                  title: context.signUpNow,
                  titleColor: UIColors.primaryColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        // SizedBox(height: UISizes.height.h40),
        // Stack(
        //   alignment: Alignment.center,
        //   children: [
        //     Container(
        //       padding: EdgeInsets.symmetric(horizontal: UISizes.width.w32),
        //       decoration: BoxDecoration(color: UIColors.hint),
        //       height: UISizes.height.h1,
        //     ),
        //     Container(
        //       color: UIColors.background,
        //       padding: EdgeInsets.symmetric(horizontal: UISizes.width.w12),
        //       child: UIText(
        //         title: context.or,
        //         titleColor: UIColors.title,
        //         fontWeight: FontWeight.w300,
        //         fontStyle: FontStyle.italic,
        //       ),
        //     ),
        //   ],
        // ),
        // SizedBox(height: UISizes.height.h12),
        // Wrap(
        //   spacing: UISizes.width.w16,
        //   children: [
        //     GestureDetector(
        //       onTap: onSignInWithFacebook,
        //       child: SvgPicture.asset(
        //         UISvgs.fbSvg,
        //         width: UISizes.square.r36,
        //         height: UISizes.square.r36,
        //       ),
        //     ),
        //     GestureDetector(
        //       onTap: onSignInWithGoogle,
        //       child: SvgPicture.asset(
        //         UISvgs.ggSvg,
        //         width: UISizes.square.r36,
        //         height: UISizes.square.r36,
        //       ),
        //     ),
        //   ],
        // ),
        SizedBox(height: UISizes.height.h12),
      ],
    );
  }

  @override
  void onForgotPasswordPressed() {
    context.router.push(const ForgotPasswordRoute());
  }

  @override
  void onSignInWithCredentials() {
    final username = _usernameController.text;
    final password = _passwordController.text;
    final usernameValidate = _onUsernameValidation(username);
    final passwordValidate = _onPasswordValidation(password);

    if (usernameValidate.isNullOrEmpty && passwordValidate.isNullOrEmpty) {
      LogUtils.d("{username: $username; password=$password}");
      _bloc.add(LoginRequestEvent(
        username: username,
        password: password,
        onSignInFailure: onSignInFailure,
        onSignInSuccess: onSignInSuccess,
      ));
    }
  }

  @override
  Future<void> onSignInWithFacebook() {
    LogUtils.methodIn();
    onSignInFailure();
    return Future.value();
  }

  @override
  Future<void> onSignInWithGoogle() {
    LogUtils.methodIn();
    return Future.value();
  }

  @override
  void onSignUpNowPressed() {
    LogUtils.methodIn();
    context.router.push(const SignUpRoute());
    context.router.push(const UserTypeRoute());
  }

  /// - MARK: Validation
  String? _onUsernameValidation(String s) {
    String? errorMessage = Constants.kEmpty;
    if (s.isEmpty) {
      errorMessage = context.errorEmpty(context.username.toLowerCase());
    } else if (!s.isValidPhoneNumber) {
      errorMessage = context.invalidPhone;
    }
    _bloc.add(ValidateChanged(usernameMessage: errorMessage));
    return errorMessage;
  }

  String? _onPasswordValidation(String s) {
    String? errorMessage = Constants.kEmpty;
    if (s.isEmpty) {
      errorMessage = context.errorEmpty(context.password.toLowerCase());
    } else if (!s.isValidPassword) {
      errorMessage = context.invalidPassword;
    }
    _bloc.add(ValidateChanged(passwordMessage: errorMessage));
    return errorMessage;
  }

  @override
  void onSignInSuccess() {
    context.router.replaceAll([
      const MainRoute(),
    ]);
  }

  @override
  void onSignInFailure() {
    _bloc.add(FailureLoginEvent(errorMessage: context.invalidCredentials));
  }
}
