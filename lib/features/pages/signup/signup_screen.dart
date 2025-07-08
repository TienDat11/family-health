import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/enums/enums.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/signup/bloc/signup_bloc.dart';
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
import 'package:glasses/features/widgets/textfields/ui_select_nation.dart';
import 'package:glasses/plugins/countries/country.dart';
import 'package:glasses/plugins/countries/country_service.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/string_utils.dart';
import 'package:glasses/shared/utils/toast_utils.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';

@RoutePage()
class SignUpScreen extends StatefulWidget {
  final UserType userType;
  const SignUpScreen({
    super.key,
    required this.userType,
  });

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

/// ID: LOGIN_B3.DANG KI _ CLIENT
/// AUTHOR: CAML
/// DATE: 14/08/2024
class _SignUpScreenState extends State<SignUpScreen> with SignUpScreenMixin {
  late TextEditingController _fullNameController;
  late TextEditingController _phoneController;
  late TextEditingController _nationController;
  late TextEditingController _emailController;
  late TextEditingController _passwordController;
  late TextEditingController _passwordConfirmController;
  late TextEditingController _referralController;
  late SignUpBloc _bloc;

  @override
  void initState() {
    _fullNameController = TextEditingController();
    _phoneController = TextEditingController();
    _nationController = TextEditingController();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _passwordConfirmController = TextEditingController();
    _referralController = TextEditingController();
    _bloc = featureLocator.get<SignUpBloc>();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      body: SingleChildScrollView(
        physics: const ClampingScrollPhysics(),
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).padding.bottom,
        ),
        child: Column(
          children: [
            SvgPicture.asset(
              UISvgs.bannerHeaderSvg,
              width: MediaQuery.of(context).size.width,
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: UISizes.width.w16,
              ),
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
            BlocSelector<SignUpBloc, SignUpState, String?>(
              selector: (state) => state.fullNameMessage,
              builder: (_, errorMessage) {
                return UITextField(
                  controller: _fullNameController,
                  validator: _onFullNameValidate,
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
            UIRequiredText(
              title: context.phoneNumber,
              titleColor: UIColors.title,
              fontWeight: FontWeight.w400,
            ),
            BlocSelector<SignUpBloc, SignUpState, String?>(
              selector: (state) => state.phoneMessage,
              builder: (_, errorMessage) {
                return UITextField(
                  keyboardType: TextInputType.phone,
                  controller: _phoneController,
                  validator: _onPhoneValidate,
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
            UIRequiredText(
              title: context.country,
              titleColor: UIColors.title,
              fontWeight: FontWeight.w400,
            ),
            BlocSelector<SignUpBloc, SignUpState, String?>(
              selector: (state) => state.nationMessage,
              builder: (_, errorMessage) {
                return UINationSelectField(
                  controller: _nationController,
                  validator: _onNationValidate,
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
              title: context.email,
              titleColor: UIColors.title,
              fontWeight: FontWeight.w400,
            ),
            BlocSelector<SignUpBloc, SignUpState, String?>(
              selector: (state) => state.emailMessage,
              builder: (_, errorMessage) {
                return UITextField(
                  keyboardType: TextInputType.emailAddress,
                  controller: _emailController,
                  validator: _onEmailValidate,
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
            UIRequiredText(
              title: context.password,
              titleColor: UIColors.title,
              fontWeight: FontWeight.w400,
            ),
            BlocSelector<SignUpBloc, SignUpState, String?>(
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
        SizedBox(height: UISizes.height.h16),
        Wrap(
          runSpacing: UISizes.height.h8,
          children: [
            UIRequiredText(
              title: context.confirmPassword,
              titleColor: UIColors.title,
              fontWeight: FontWeight.w400,
            ),
            BlocSelector<SignUpBloc, SignUpState, String?>(
              selector: (state) => state.confirmPasswordMessage,
              builder: (_, errorMessage) {
                return UISecureField(
                  controller: _passwordConfirmController,
                  validator: _onPasswordConfirmValidation,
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
              title: context.referralCode,
              titleColor: UIColors.title,
              fontWeight: FontWeight.w400,
            ),
            BlocSelector<SignUpBloc, SignUpState, String?>(
              selector: (state) => state.referralMessage,
              builder: (_, errorMessage) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: UITextField(
                        controller: _referralController,
                        validator: _onReferralValidation,
                        errorMessage: errorMessage,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: UISizes.width.w8),
                      child: GestureDetector(
                        onTap: _onScanReferralQr,
                        child: Container(
                          width: UISizes.height.h48,
                          height: UISizes.height.h48,
                          decoration: BoxDecoration(
                            color: UIColors.background,
                            borderRadius: BorderRadius.circular(UISizes.square.r8),
                            boxShadow: [
                              BoxShadow(
                                color: UIColors.black.withOpacity(0.04),
                                blurRadius: UISizes.square.r12,
                              ),
                            ],
                          ),
                          alignment: Alignment.center,
                          child: SvgPicture.asset(
                            UISvgs.qrScanSvg,
                            width: UISizes.square.r32,
                            height: UISizes.square.r32,
                            color: UIColors.primary,
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
            Padding(
              padding: EdgeInsets.only(top: UISizes.height.h4),
              child: UIText(
                title: 'Bạn có thể nhập hoặc quét mã QR giới thiệu.',
                titleColor: UIColors.text,
                titleSize: UISizes.font.sp12,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
        SizedBox(height: UISizes.height.h32),
        BlocSelector<SignUpBloc, SignUpState, bool>(
          selector: (state) => state.isEnabled,
          builder: (_, isEnabled) {
            return UIFullFillButton(
              onPressed: onRegister,
              isFullWidth: true,
              isEnabled: isEnabled,
              backgroundColor: UIColors.primary,
              child: UIText(
                title: context.register,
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
  void onRegister() {
    final fullName = _fullNameController.text;
    final phoneNumber = _phoneController.text;
    final nation = _nationController.text;
    final emailAddress = _emailController.text;
    final password = _passwordController.text;
    final confirmPassword = _passwordConfirmController.text;
    final referral = _referralController.text;

    final fullNameValidate = _onFullNameValidate(fullName);
    final phoneValidate = _onPhoneValidate(phoneNumber);
    final nationValidate = _onNationValidate(nation);
    final emailValidate = _onEmailValidate(emailAddress);
    final passwordValidate = _onPasswordValidation(password);
    final confirmPassValidate = _onPasswordConfirmValidation(confirmPassword);
    final referralValidate = _onReferralValidation(referral);

    if (fullNameValidate.isNullOrEmpty &&
        phoneValidate.isNullOrEmpty &&
        nationValidate.isNullOrEmpty &&
        emailValidate.isNullOrEmpty &&
        passwordValidate.isNullOrEmpty &&
        confirmPassValidate.isNullOrEmpty &&
        referralValidate.isNullOrEmpty) {
      LocalCountry? country = LocalCountryService().findByName(nation);
      _bloc.add(RegisterRequestEvent(
        fullName: fullName,
        phoneNumber: phoneNumber,
        nation: country?.countryCode ?? Constants.kEmpty,
        password: password,
        email: emailAddress,
        referral: referral,
        onSignUpFailure: onRegisterFailure,
        onSignUpSuccess: onRegisterSuccess,
        userType: widget.userType,
      ));
    }
  }

  @override
  void onRegisterFailure() {
    ToastUtils.show(
      context,
      message: context.phoneNumberAlreadyRegisteredPleaseEnterAnother,
    );
  }

  @override
  void onRegisterSuccess() {
    ToastUtils.show(
      context,
      title: context.success,
      message: context.pleaseConfirmEmail,
      bgColor: UIColors.green300,
      prColor: UIColors.green500,
    );
    context.router.replaceAll([
      EnterOTPRoute(
        screenType: OTPScreenType.client,
        email: _emailController.text,
        phoneNumber: _phoneController.text,
      ),
    ]);
  }

  @override
  void onSignInNowPressed() {
    if (context.router.canPop()) {
      context.router.popForced();
    } else {
      context.replaceRoute(const SignInRoute());
    }
  }

  Future<void> _onScanReferralQr() async {
    final qrCode = await context.router.push<String>(QrScanRoute());
    if (qrCode != null && qrCode.isNotEmpty) {
      _referralController.text = qrCode;
      _onReferralValidation(qrCode);
      setState(() {});
    }
  }

  /// MARK: - Validation
  String? _onFullNameValidate(String s) {
    String errorMessage = Constants.kEmpty;
    if (s.isEmpty) {
      errorMessage = context.errorEmpty(context.fullName.toLowerCase());
    }
    _bloc.add(ValidateChanged(fullNameMessage: errorMessage, fullName: s));
    return errorMessage;
  }

  String? _onPhoneValidate(String s) {
    String errorMessage = Constants.kEmpty;
    if (s.isEmpty) {
      errorMessage = context.errorEmpty(context.phoneNumber.toLowerCase());
    } else if (!s.isValidPhoneNumber) {
      errorMessage = context.invalidPhone;
    }
    _bloc.add(ValidateChanged(phoneMessage: errorMessage, phone: s));
    return errorMessage;
  }

  String? _onNationValidate(String s) {
    String errorMessage = Constants.kEmpty;
    if (s.isEmpty) {
      errorMessage = context.errorEmpty(context.country.toLowerCase());
    }
    _bloc.add(ValidateChanged(nationMessage: errorMessage, nation: s));
    return errorMessage;
  }

  String? _onEmailValidate(String s) {
    String errorMessage = Constants.kEmpty;
    if (!s.isNullOrEmpty && !s.isValidEmail) {
      errorMessage = context.invalidEmail;
    }
    _bloc.add(ValidateChanged(emailMessage: errorMessage, email: s));
    return errorMessage;
  }

  String? _onPasswordValidation(String s) {
    String errorMessage = Constants.kEmpty;
    if (s.isEmpty) {
      errorMessage = context.errorEmpty(context.password.toLowerCase());
    } else if (!s.isValidPassword) {
      errorMessage = context.invalidPassword;
    } else if (s == _passwordConfirmController.text) {
      _bloc.add(ValidateChanged(
          confirmPasswordMessage: Constants.kEmpty,
          confirmPassword: _passwordConfirmController.text));
    }
    _bloc.add(ValidateChanged(passwordMessage: errorMessage, password: s));
    return errorMessage;
  }

  String? _onPasswordConfirmValidation(String s) {
    String errorMessage = Constants.kEmpty;
    if (s.isEmpty) {
      errorMessage = context.errorEmpty(context.confirmPassword.toLowerCase());
    } else if (!s.isValidPassword) {
      errorMessage = context.invalidPassword;
    } else if (s != _passwordController.text) {
      errorMessage = context.passwordNotMatching;
    }
    _bloc.add(ValidateChanged(
        confirmPasswordMessage: errorMessage, confirmPassword: s));
    return errorMessage;
  }

  String? _onReferralValidation(String s) {
    String errorMessage = Constants.kEmpty;
    _bloc.add(ValidateChanged(referralMessage: errorMessage, referral: s));
    return errorMessage;
  }
}
