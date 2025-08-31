import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/enums/enums.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/otp/bloc/enter_otp_bloc.dart';
import 'package:glasses/features/pages/otp/enter_otp_screen_mixin.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/dialogs/succeed_register_password_dialog.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/textfields/textfields.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/string_utils.dart';

@RoutePage()
class EnterOTPScreen extends StatefulWidget {
  final OTPScreenType screenType;
  final String? id;
  final String? email;
  final String? phoneNumber;

  const EnterOTPScreen({
    super.key,
    required this.screenType,
    this.id,
    this.email,
    this.phoneNumber,
  });

  @override
  State<EnterOTPScreen> createState() => _EnterOTPScreenState();
}

class _EnterOTPScreenState extends State<EnterOTPScreen>
    with
        EnterOtpScreenMixin,
        WrongOtpDialogDelegate,
        SucceedRegisterPasswordDelegate,
        ServiceRegistrationSuccessDialogDelegate {
  late EnterOtpBloc _bloc;

  @override
  void initState() {
    super.initState();
    _bloc = featureLocator.get<EnterOtpBloc>();
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      body: BaseView(
        resizeToAvoidBottomInset: false,
        safeArea: true,
        body: Column(
          children: [
            SvgPicture.asset(UISvgs.otpSvg),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
              child: Column(
                children: [
                  UIText(
                    title: context.confirmOTPCode,
                    titleSize: UISizes.font.sp16,
                    fontWeight: FontWeight.w600,
                    titleColor: UIColors.text,
                  ),
                  SizedBox(height: UISizes.height.h16),
                  UIText(
                    title: context.enterOTPCodeSentToYourEmailForRegistration,
                    // context.enterTheOTPCode(
                    //   getLastFourDigits(widget.phoneNumber), )
                    // note: Tạm thời quên mật khẩu bằng Email,, nên để thông báo Email

                    textAlign: TextAlign.center,
                    titleColor: UIColors.title,
                    titleSize: UISizes.font.sp14,
                  ),
                  SizedBox(height: UISizes.height.h16),
                  UIOtpTextField(
                    numberOfFields: 6,
                    onSubmit: _onOtpSubmitted,
                    onCodeChanged: _onOtpChanged,
                  ),
                  SizedBox(height: UISizes.height.h16),
                  Wrap(
                    spacing: UISizes.width.w4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      UIText(
                        title: context.didNotReceiveTheOTPCode,
                        titleColor: UIColors.text,
                        fontWeight: FontWeight.w400,
                      ),
                      GestureDetector(
                        onTap: onResendOTPNow,
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: UISizes.height.h8,
                          ),
                          child: UIText(
                            title: context.resendCodeNow,
                            titleColor: UIColors.primaryColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: UISizes.height.h32),
                  BlocSelector<EnterOtpBloc, EnterOtpState, bool>(
                    selector: (state) => state.isEnabled,
                    builder: (_, isEnabled) {
                      return UIFullFillButton(
                        onPressed: isEnabled ? onConfirm : null,
                        isFullWidth: true,
                        backgroundColor: UIColors.primary,
                        child: UIText(
                          title: context.confirm,
                          titleColor: UIColors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Future<void> onConfirm() {
    confirmOtpSucceed();
    return Future.value();
  }

  @override
  void onRegistrationSuccessConfirm() {
    context.router.replaceAll([
      const SignInRoute(),
    ]);
  }

  @override
  Future<void> onResendOTPNow() {
    _bloc.add(ResendOtpEvent(
      email: widget.email,
      phoneNumber: widget.phoneNumber,
    ));
    return Future.value();
  }

  void _onOtpSubmitted(String value) {}

  void _onOtpChanged(bool isEnabled, String value) {
    _bloc.add(OtpChanged(isEnabled: isEnabled, code: value));
  }

  String getLastFourDigits(String? phoneNumber) {
    if (phoneNumber.isNullOrEmpty) return Constants.kEmpty;
    if (phoneNumber!.length >= 4) {
      return phoneNumber.substring(phoneNumber.length - 4);
    } else {
      return phoneNumber;
    }
  }

  @override
  void confirmOtpFailed() {
    WrongOtpDialog()
      ..initialize(context: context)
      ..delegate = this
      ..show();
  }

  @override
  void onDialogConfirmPressed() {
    _bloc.add(OtpChanged(isEnabled: false, code: ''));
  }

  void onCheckOtpSuccess() {
    if (widget.screenType == OTPScreenType.technician) {
      ServiceRegistrationSuccessDialog()
        ..initialize(context: context)
        ..delegate = this
        ..show();
      return;
    }
    if (widget.screenType == OTPScreenType.client) {
      onChangeSuccess();
      return;
    } else {
      context.router.push(
        ResetPasswordRoute(email: widget.email),
      );
    }
  }

  @override
  void confirmOtpSucceed() {
    if (widget.screenType == OTPScreenType.client) {
      _bloc.add(EnterOtpForgotRequest(
        otp: _bloc.state.otpCode,
        email: widget.email,
        onCheckOtpSuccess: onCheckOtpSuccess,
        onCheckOtpFailure: confirmOtpFailed,
      ));
      return;
    }
    if (widget.screenType == OTPScreenType.forgot) {
      _bloc.add(EnterOtpForgotRequest(
        otp: _bloc.state.otpCode,
        email: widget.email,
        onCheckOtpSuccess: onCheckOtpSuccess,
        onCheckOtpFailure: confirmOtpFailed,
      ));
      return;
    }
    if (widget.screenType == OTPScreenType.technician) {
      _bloc.add(EnterOtpTechnicianRequest(
        otp: _bloc.state.otpCode,
        email: widget.email,
        phoneNumber: widget.phoneNumber,
        onCheckOtpSuccess: onCheckOtpSuccess,
        onCheckOtpFailure: confirmOtpFailed,
      ));
      return;
    }
  }

  @override
  void onDialogRegisterConfirmPressed() {
    context.router.replaceAll([const SignInRoute()]);
  }

  void onChangeSuccess() {
    SucceedRegisterPasswordDialog()
      ..initialize(context: context)
      ..delegatee = this
      ..show();
  }
}
