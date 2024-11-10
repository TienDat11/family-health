import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/reset-password/bloc/reset_password_bloc.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/headers/back_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/textfields/textfields.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:glasses/shared/utils/string_utils.dart';

mixin ResetPasswordInterface {
  Future<void> onPasswordChanged();
  void onChangeSuccess();
  void onChangeFailure();
}

@RoutePage()
class ResetPasswordScreen extends StatefulWidget {
  final String? email;
  const ResetPasswordScreen({super.key, this.email});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen>
    with ResetPasswordInterface, SucceedResetPasswordDelegate {
  late ResetPasswordBloc _bloc;
  late TextEditingController _passwordController;
  late TextEditingController _confirmPasswordController;

  @override
  void initState() {
    _bloc = featureLocator.get<ResetPasswordBloc>();
    super.initState();
    _passwordController = TextEditingController();
    _confirmPasswordController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      body: BaseView(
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
              BlocSelector<ResetPasswordBloc, ResetPasswordState, String?>(
                selector: (state) => state.passwordMessage,
                builder: (_, errorMessage) {
                  return UISecureField(
                    controller: _passwordController,
                    validator: _onPasswordValidation,
                    errorMessage: errorMessage,
                  );
                },
              ),
              SizedBox(height: UISizes.height.h16),
              UIText(
                title: context.confirmPassword,
                titleColor: UIColors.title,
                fontWeight: FontWeight.w400,
                titleSize: UISizes.font.sp14,
              ),
              SizedBox(height: UISizes.height.h8),
              BlocSelector<ResetPasswordBloc, ResetPasswordState, String?>(
                selector: (state) => state.confirmPasswordMessage,
                builder: (_, errorMessage) {
                  return UISecureField(
                    controller: _confirmPasswordController,
                    validator: _onPasswordConfirmValidation,
                    errorMessage: errorMessage,
                  );
                },
              ),
              SizedBox(height: UISizes.height.h32),
              BlocSelector<ResetPasswordBloc, ResetPasswordState, bool>(
                selector: (state) => state.isEnabled,
                builder: (_, isEnabled) {
                  return UIFullFillButton(
                    onPressed: onPasswordChanged,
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

  @override
  Future<void> onPasswordChanged() {
    final String password = _passwordController.text;
    final String confirmPassword = _confirmPasswordController.text;

    final passwordValidate = _onPasswordValidation(password);
    final confirmValidate = _onPasswordConfirmValidation(confirmPassword);
    if (passwordValidate.isNullOrEmpty && confirmValidate.isNullOrEmpty) {
      _bloc.add(ChangePasswrordRequest(
        email: widget.email,
        newPassword: confirmPassword,
        onChangePasswordSuccess: onChangeSuccess,
      ));
    }
    return Future.value();
  }

  String? _onPasswordValidation(String s) {
    String? errorMessage = Constants.kEmpty;
    if (s.isEmpty) {
      errorMessage = context.errorEmpty(context.newPassword.toLowerCase());
    } else if (!s.isValidPassword) {
      errorMessage = context.invalidPassword;
    }
    _bloc.add(ValidateChanged(passwordMessage: errorMessage));

    if (errorMessage.isNullOrEmpty) {
      _onPasswordConfirmValidation(_confirmPasswordController.text);
    }

    return errorMessage;
  }

  String? _onPasswordConfirmValidation(String s) {
    String? errorMessage = Constants.kEmpty;
    if (s.isEmpty) {
      errorMessage = context.errorEmpty(context.confirmPassword.toLowerCase());
    } else if (!s.isValidPassword) {
      errorMessage = context.invalidPassword;
    } else if (s != _passwordController.text) {
      errorMessage = context.passwordNotMatching;
    }
    _bloc.add(ValidateChanged(confirmPasswordMessage: errorMessage));
    return errorMessage;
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
