import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/enums/enums.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/forgot/bloc/forgot_password_bloc.dart';
import 'package:glasses/features/pages/forgot/forgot_password_interface.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/headers/back_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/textfields/textfields.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/string_utils.dart';

// forgot (1)
@RoutePage()
class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen>
    with ForgotPasswordInterface {
  late ForgotPasswordBloc _bloc;
  late TextEditingController _phoneController;
  late TextEditingController _emailController;

  @override
  void initState() {
    _bloc = featureLocator.get<ForgotPasswordBloc>();
    super.initState();
    _phoneController = TextEditingController();
    _emailController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      body: BaseView(
        header: const BackHeader(),
        body: Padding(
          padding: EdgeInsets.all(UISizes.square.r16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UIText(
                title: context.forgotYourPassword,
                titleColor: UIColors.text,
                fontWeight: FontWeight.w700,
                titleSize: UISizes.font.sp20,
              ),
              SizedBox(height: UISizes.height.h24),
              UIText(
                title:
                    "Nhập Email đã đăng ký của bạn dưới đây để nhận mã OTP đặt lại mật khẩu.",
                // context.enterYourPhoneNumberToReceiveCode,
                // note: Tạm thời đăng ký bằng Email, nên để thông báo nhận ở Email
                titleColor: UIColors.title,
                fontWeight: FontWeight.w500,
                titleSize: UISizes.font.sp14,
              ),
              SizedBox(height: UISizes.height.h48),
              UIText(
                // title: context.phoneNumber,
                title: context.email,
                titleColor: UIColors.title,
                fontWeight: FontWeight.w400,
                titleSize: UISizes.font.sp14,
              ),
              SizedBox(height: UISizes.height.h8),
              BlocSelector<ForgotPasswordBloc, ForgotPasswordState, String?>(
                selector: (state) => state.phoneMessage,
                builder: (context, errorMessage) {
                  // return UIPhoneField(
                  //   controller: _phoneController,
                  //   onPhoneChanged: _onPhoneChanged,
                  //   validator: _onPhoneValidate,
                  //   errorMessage: errorMessage,
                  // );
                  return UITextField(
                    keyboardType: TextInputType.emailAddress,
                    controller: _emailController,
                    validator: _onEmailValidate,
                    errorMessage: errorMessage,
                  );
                },
              ),
              BlocSelector<ForgotPasswordBloc, ForgotPasswordState, String?>(
                selector: (state) => state.errorMessage,
                builder: (_, errorMessage) {
                  return (errorMessage.isNullOrEmpty)
                      ? const SizedBox.shrink()
                      : Container(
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
              SizedBox(height: UISizes.height.h32),
              BlocSelector<ForgotPasswordBloc, ForgotPasswordState, bool>(
                selector: (state) => state.isEnabled,
                builder: (_, isEnabled) {
                  return UIFullFillButton(
                    onPressed: onSubmit,
                    isFullWidth: true,
                    isEnabled: isEnabled,
                    backgroundColor: UIColors.primary,
                    child: UIText(
                      title: context.sendYourInformation,
                      titleColor: UIColors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  );
                },
              )
            ],
          ),
        ),
      ),
    );
  }

  String? _onEmailValidate(String s) {
    String errorMessage = Constants.kEmpty;
    if (!s.isNullOrEmpty && !s.isValidEmail) {
      errorMessage = context.invalidEmail;
    }
    _bloc.add(PhoneChanged(phoneMessage: errorMessage));
    return errorMessage;
  }

  String? _onPhoneValidate(String s) {
    String? errorMessage = Constants.kEmpty;
    if (s.isEmpty) {
      errorMessage = context.errorEmpty(context.phoneNumber.toLowerCase());
    } else if (!s.isValidPhoneNumber) {
      errorMessage = context.invalidPhone;
    }
    _bloc.add(PhoneChanged(phoneMessage: errorMessage));
    return errorMessage;
  }

  void _onPhoneChanged(bool isValid, String phone) {}

  void onForgotPassSuccess() {
    context.router.push(EnterOTPRoute(
      screenType: OTPScreenType.forgot,
      email: _emailController.text,
      phoneNumber: _phoneController.text,
    ));
  }

  void onForgotPassFailure() {
    _bloc.add(EmailNotFoundEvent(
      errorMessage: context.emailNotFound,
    ));
  }

  @override
  Future<void> onSubmit() {
    // final phoneNumber = _phoneController.text;
    // final validateResult = _onPhoneValidate(phoneNumber);
    // if (validateResult.isNullOrEmpty) {
    //   context.router.push(EnterOTPRoute(screenType: OTPScreenType.forgot));
    // }
    // return Future.value();
    final email = _emailController.text;
    final validateResult = _onEmailValidate(email);
    if (validateResult.isNullOrEmpty) {
      _bloc.add(EmailSubmitted(
        email: email,
        onForgotPassSuccess: onForgotPassSuccess,
        onForgotPassFailure: onForgotPassFailure,
      ));
    }
    return Future.value();
  }
}
