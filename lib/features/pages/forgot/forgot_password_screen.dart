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

  @override
  void initState() {
    _bloc = featureLocator.get<ForgotPasswordBloc>();
    super.initState();
    _phoneController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _bloc,
      child: BaseView(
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
                title: context.enterYourPhoneNumberToReceiveCode,
                titleColor: UIColors.title,
                fontWeight: FontWeight.w500,
                titleSize: UISizes.font.sp14,
              ),
              SizedBox(height: UISizes.height.h48),
              UIText(
                title: context.phoneNumber,
                titleColor: UIColors.title,
                fontWeight: FontWeight.w400,
                titleSize: UISizes.font.sp14,
              ),
              SizedBox(height: UISizes.height.h8),
              BlocSelector<ForgotPasswordBloc, ForgotPasswordState, String?>(
                selector: (state) => state.phoneMessage,
                builder: (context, errorMessage) {
                  return UIPhoneField(
                    controller: _phoneController,
                    onPhoneChanged: _onPhoneChanged,
                    validator: _onPhoneValidate,
                    errorMessage: errorMessage,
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

  @override
  Future<void> onSubmit() {
    final phoneNumber = _phoneController.text;
    final validateResult = _onPhoneValidate(phoneNumber);
    if (validateResult.isNullOrEmpty) {
      context.router.push(EnterOTPRoute(screenType: OTPScreenType.forgot));
    }
    return Future.value();
  }
}
