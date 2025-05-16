import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/change-password/bloc/change_password_bloc.dart';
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
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/string_utils.dart';

mixin ProfileChangedPasswordRequestMixin {
  void onPasswordChangedSuccess();
  void onPasswordChangedFailure();
}

@RoutePage()
class ProfileChangePasswordScreen extends StatefulWidget {
  const ProfileChangePasswordScreen({super.key});

  @override
  State<ProfileChangePasswordScreen> createState() =>
      _ProfileChangePasswordScreenState();
}

class _ProfileChangePasswordScreenState
    extends State<ProfileChangePasswordScreen>
    with
        ProfileChangedPasswordRequestMixin,
        ProfileChangePasswordSuccessDialogDelegate {
  late ChangePasswordBloc _bloc;
  late TextEditingController _passwordController;
  late TextEditingController _newPasswordController;
  late TextEditingController _confirmPasswordController;

  @override
  void initState() {
    _bloc = featureLocator.get<ChangePasswordBloc>();
    super.initState();
    _passwordController = TextEditingController();
    _newPasswordController = TextEditingController();
    _confirmPasswordController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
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
                  title: context.currentPassword,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                  titleSize: UISizes.font.sp14,
                ),
                BlocSelector<ChangePasswordBloc, ChangePasswordState, String?>(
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
            Wrap(
              runSpacing: UISizes.square.r8,
              children: [
                UIText(
                  title: context.newPassword,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                  titleSize: UISizes.font.sp14,
                ),
                BlocSelector<ChangePasswordBloc, ChangePasswordState, String?>(
                  selector: (state) => state.newPasswordMessage,
                  builder: (_, errorMessage) {
                    return UISecureField(
                      controller: _newPasswordController,
                      validator: _onNewPasswordValidation,
                      errorMessage: errorMessage,
                    );
                  },
                ),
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
                BlocSelector<ChangePasswordBloc, ChangePasswordState, String?>(
                  selector: (state) => state.confirmPasswordMessage,
                  builder: (_, errorMessage) {
                    return UISecureField(
                      controller: _confirmPasswordController,
                      validator: _onPasswordConfirmValidation,
                      errorMessage: errorMessage,
                    );
                  },
                ),
              ],
            ),
            BlocSelector<ChangePasswordBloc, ChangePasswordState, bool>(
              selector: (state) => state.isEnabled,
              builder: (_, isEnabled) {
                return Container(
                  margin: EdgeInsets.only(top: UISizes.square.r8),
                  child: UIFullFillButton(
                    onPressed: () {
                      onPasswordChanged();
                    },
                    isFullWidth: true,
                    isEnabled: isEnabled,
                    backgroundColor: UIColors.primary,
                    child: UIText(
                      title: context.save,
                      titleColor: UIColors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void onPasswordChanged() {
    final String password = _passwordController.text;
    final String newPassword = _newPasswordController.text;
    final String confirmPassword = _confirmPasswordController.text;

    final passwordValidate = _onPasswordValidation(password);
    final newValidate = _onNewPasswordValidation(newPassword);
    final confirmValidate = _onPasswordConfirmValidation(confirmPassword);

    if (passwordValidate.isNullOrEmpty &&
        newValidate.isNullOrEmpty &&
        confirmValidate.isNullOrEmpty) {
      _bloc.add(OnChangedPasswordRequest(
        password: password,
        newPassword: newPassword,
        onSuccess: onPasswordChangedSuccess,
        onFailure: onPasswordChangedFailure,
      ));
    }
  }

  String? _onPasswordValidation(String s) {
    String? errorMessage = Constants.kEmpty;
    if (s.isEmpty) {
      errorMessage = context.errorEmpty("Mật khẩu hiện tại".toLowerCase());
    } else if (!s.isValidPassword) {
      errorMessage = context.invalidPassword;
    }
    _bloc.add(ValidateChanged(passwordMessage: errorMessage));

    return errorMessage;
  }

  String? _onNewPasswordValidation(String s) {
    String? errorMessage = Constants.kEmpty;
    if (s.isEmpty) {
      errorMessage = context.errorEmpty(context.newPassword.toLowerCase());
    } else if (!s.isValidPassword) {
      errorMessage = context.invalidPassword;
    }
    _bloc.add(ValidateChanged(newPasswordMessage: errorMessage));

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
    } else if (s != _newPasswordController.text) {
      errorMessage = context.passwordNotMatching;
    }
    _bloc.add(ValidateChanged(confirmPasswordMessage: errorMessage));
    return errorMessage;
  }

  @override
  void onPasswordChangedFailure() {
    ProfileChangePasswordFailureDialog()
      ..initialize(context: context)
      ..show();
  }

  @override
  void onPasswordChangedSuccess() {
    ProfileChangePasswordSuccessDialog()
      ..initialize(context: context)
      ..delegate = this
      ..show();
  }

  @override
  void onClose() {
    context.router.popForced();
  }
}
