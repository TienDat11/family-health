import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/techpages/signup/bloc/technician_sign_up_bloc.dart';
import 'package:glasses/features/techpages/signup/technician_sign_up_mixin.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/labels/ui_required_text.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/textfields/textfields.dart';
import 'package:glasses/shared/utils/log_utils.dart';

@RoutePage()
class TechnicianSignUpScreen extends StatefulWidget {
  const TechnicianSignUpScreen({super.key});

  @override
  State<TechnicianSignUpScreen> createState() => _TechnicianSignUpScreenState();
}

/// AUTHOR: HoangDang
/// DATE: 19/11/2024
class _TechnicianSignUpScreenState extends State<TechnicianSignUpScreen>
    with WidgetsBindingObserver, TechnicianSignUpScreenMixin {
  late TechnicianSignUpBloc _bloc;

  late TextEditingController _fullNameController;
  late TextEditingController _phoneController;
  late TextEditingController _yearController;
  late TextEditingController _genderController;
  late TextEditingController _emailController;
  late TextEditingController _describeYourselfController;
  late TextEditingController _cityController;
  late TextEditingController _districtController;
  late TextEditingController _wardController;
  late TextEditingController _specificAddressController;
  late TextEditingController _referralCodeController;
  late TextEditingController _passwordController;
  late TextEditingController _passwordConfirmController;

  @override
  void initState() {
    _bloc = featureLocator.get<TechnicianSignUpBloc>();

    _fullNameController = TextEditingController();
    _phoneController = TextEditingController();
    _yearController = TextEditingController();
    _genderController = TextEditingController();
    _emailController = TextEditingController();
    _describeYourselfController = TextEditingController();
    _cityController = TextEditingController();
    _districtController = TextEditingController();
    _wardController = TextEditingController();
    _specificAddressController = TextEditingController();
    _referralCodeController = TextEditingController();
    _passwordController = TextEditingController();
    _passwordConfirmController = TextEditingController();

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
              child: _buildTechnicianForm(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTechnicianForm() {
    return Column(
      children: [
        UIText(
          title: 'TRỞ THÀNH KỸ THUẬT VIÊN FAMILY HEALTH',
          titleColor: UIColors.primary,
          titleSize: UISizes.font.sp17,
          fontWeight: FontWeight.w700,
        ),
        SizedBox(height: UISizes.height.h16),
        Align(
          alignment: Alignment.centerLeft,
          child: UIText(
            titleSize: UISizes.font.sp15,
            title: "Ảnh bản thân",
            titleColor: UIColors.title,
            fontWeight: FontWeight.w700,
          ),
        ),
        Align(
          alignment: Alignment.centerLeft,
          child: UIText(
            titleSize: UISizes.font.sp15,
            title: "Lưu ý:",
            titleColor: UIColors.red400,
            fontWeight: FontWeight.w400,
          ),
        ),
        Align(
          alignment: Alignment.centerLeft,
          child: UIText(
            titleSize: UISizes.font.sp15,
            title:
                "- Không đăng ảnh ảo, hở hang. Ảnh cần rõ mặt, rõ nét, nghiêm túc",
            titleColor: UIColors.red400,
            fontWeight: FontWeight.w400,
          ),
        ),
        Align(
          alignment: Alignment.centerLeft,
          child: UIText(
            titleSize: UISizes.font.sp15,
            title: "- Kích thước ảnh không quá 5Mb",
            titleColor: UIColors.red400,
            fontWeight: FontWeight.w400,
          ),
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
            BlocSelector<TechnicianSignUpBloc, TechnicianSignUpState, String?>(
              selector: (state) => state.fullNameMessage,
              builder: (_, errorMessage) {
                return UITextField(
                  controller: _fullNameController,
                  // validator: ,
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
            BlocSelector<TechnicianSignUpBloc, TechnicianSignUpState, String?>(
              selector: (state) => state.phoneMessage,
              builder: (_, errorMessage) {
                return UITextField(
                  keyboardType: TextInputType.phone,
                  controller: _phoneController,
                  // validator: _onPhoneValidate,
                  errorMessage: errorMessage,
                );
              },
            ),
          ],
        ),
        SizedBox(height: UISizes.height.h16),
        Row(
          children: [
            Expanded(
              child: Wrap(
                runSpacing: UISizes.height.h8,
                children: [
                  UIRequiredText(
                    title: "Năm sinh",
                    titleColor: UIColors.title,
                    fontWeight: FontWeight.w400,
                  ),
                  BlocSelector<TechnicianSignUpBloc, TechnicianSignUpState,
                      String?>(
                    selector: (state) => state.yearMessage,
                    builder: (_, errorMessage) {
                      return UISelectField(
                        placeholder: context.pleaseEntering,
                        onPressed: onBirthdaySelectFieldPressed,
                        // validator: _onPhoneValidate,
                        // errorMessage: errorMessage,
                      );
                    },
                  ),
                ],
              ),
            ),
            SizedBox(width: UISizes.height.h16),
            Expanded(
              child: Wrap(
                runSpacing: UISizes.height.h8,
                children: [
                  UIRequiredText(
                    title: "Giới tính",
                    titleColor: UIColors.title,
                    fontWeight: FontWeight.w400,
                  ),
                  BlocSelector<TechnicianSignUpBloc, TechnicianSignUpState,
                      String?>(
                    selector: (state) => state.genderMessage,
                    builder: (_, errorMessage) {
                      return UITextField(
                        keyboardType: TextInputType.phone,
                        controller: _genderController,
                        // validator: _onPhoneValidate,
                        errorMessage: errorMessage,
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: UISizes.height.h16),
        Wrap(
          runSpacing: UISizes.height.h8,
          children: [
            UIRequiredText(
              title: "Email",
              titleColor: UIColors.title,
              fontWeight: FontWeight.w400,
            ),
            BlocSelector<TechnicianSignUpBloc, TechnicianSignUpState, String?>(
              selector: (state) => state.emailMessage,
              builder: (_, errorMessage) {
                return UITextField(
                  keyboardType: TextInputType.phone,
                  controller: _emailController,
                  // validator: _onPhoneValidate,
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
              title: "Mô tả bản thân",
              titleColor: UIColors.title,
              fontWeight: FontWeight.w400,
            ),
            BlocSelector<TechnicianSignUpBloc, TechnicianSignUpState, String?>(
              selector: (state) => state.describeYourselfMessage,
              builder: (_, errorMessage) {
                return UITextField(
                  maxLines: 4,
                  controller: _describeYourselfController,
                  errorMessage: errorMessage,
                );
              },
            ),
          ],
        ),
        SizedBox(height: UISizes.height.h16),
        Align(
          alignment: Alignment.centerLeft,
          child: UIText(
            titleSize: UISizes.font.sp15,
            title: "Địa chỉ hiện tại",
            titleColor: UIColors.title,
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: UISizes.height.h16),
        Row(
          children: [
            Expanded(
              child: Wrap(
                runSpacing: UISizes.height.h8,
                children: [
                  UIRequiredText(
                    title: "Tỉnh/Thành phố",
                    titleColor: UIColors.title,
                    fontWeight: FontWeight.w400,
                  ),
                  BlocSelector<TechnicianSignUpBloc, TechnicianSignUpState,
                      String?>(
                    selector: (state) => state.cityMessage,
                    builder: (_, errorMessage) {
                      return UITextField(
                        keyboardType: TextInputType.name,
                        controller: _cityController,
                        // validator: _onPhoneValidate,
                        errorMessage: errorMessage,
                      );
                    },
                  ),
                ],
              ),
            ),
            SizedBox(width: UISizes.height.h16),
            Expanded(
              child: Wrap(
                runSpacing: UISizes.height.h8,
                children: [
                  UIRequiredText(
                    title: "Quận/Huyện",
                    titleColor: UIColors.title,
                    fontWeight: FontWeight.w400,
                  ),
                  BlocSelector<TechnicianSignUpBloc, TechnicianSignUpState,
                      String?>(
                    selector: (state) => state.districtMessage,
                    builder: (_, errorMessage) {
                      return UITextField(
                        keyboardType: TextInputType.phone,
                        controller: _districtController,
                        // validator: _onPhoneValidate,
                        errorMessage: errorMessage,
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: UISizes.height.h16),
        Row(
          children: [
            Expanded(
              child: Wrap(
                runSpacing: UISizes.height.h8,
                children: [
                  UIRequiredText(
                    title: "Phường/Xã",
                    titleColor: UIColors.title,
                    fontWeight: FontWeight.w400,
                  ),
                  BlocSelector<TechnicianSignUpBloc, TechnicianSignUpState,
                      String?>(
                    selector: (state) => state.wardMessage,
                    builder: (_, errorMessage) {
                      return UITextField(
                        keyboardType: TextInputType.name,
                        controller: _wardController,
                        // validator: _onPhoneValidate,
                        errorMessage: errorMessage,
                      );
                    },
                  ),
                ],
              ),
            ),
            SizedBox(width: UISizes.height.h16),
            Expanded(
              child: Wrap(
                runSpacing: UISizes.height.h8,
                children: [
                  UIText(
                    title: "Địa chỉ cụ thể",
                    titleColor: UIColors.title,
                    fontWeight: FontWeight.w400,
                  ),
                  BlocSelector<TechnicianSignUpBloc, TechnicianSignUpState,
                      String?>(
                    selector: (state) => state.specificAddressMessage,
                    builder: (_, errorMessage) {
                      return UITextField(
                        keyboardType: TextInputType.name,
                        controller: _specificAddressController,
                        // validator: _onPhoneValidate,
                        errorMessage: errorMessage,
                      );
                    },
                  ),
                ],
              ),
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
            BlocSelector<TechnicianSignUpBloc, TechnicianSignUpState, String?>(
              selector: (state) => state.referralMessage,
              builder: (_, errorMessage) {
                return UITextField(
                  controller: _referralCodeController,
                  // validator: _onReferralValidation,
                  errorMessage: errorMessage,
                );
              },
            ),
          ],
        ),
        SizedBox(height: UISizes.height.h16),
        Align(
          alignment: Alignment.centerLeft,
          child: UIText(
            titleSize: UISizes.font.sp15,
            title: "Ảnh CCCD",
            titleColor: UIColors.title,
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: UISizes.height.h16),
        Align(
          alignment: Alignment.centerLeft,
          child: UIText(
            titleSize: UISizes.font.sp15,
            title:
                "Vui lòng tải lên 2 hình ảnh mặt trước và sau thẻ căn cước công dân của bạn.",
            titleColor: UIColors.gray400,
            fontWeight: FontWeight.w400,
          ),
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
            BlocSelector<TechnicianSignUpBloc, TechnicianSignUpState, String?>(
              selector: (state) => state.passwordMessage,
              builder: (_, errorMessage) {
                return UISecureField(
                  controller: _passwordController,
                  // validator: _onPasswordValidation,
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
            BlocSelector<TechnicianSignUpBloc, TechnicianSignUpState, String?>(
              selector: (state) => state.confirmPasswordMessage,
              builder: (_, errorMessage) {
                return UISecureField(
                  controller: _passwordConfirmController,
                  // validator: _onPasswordConfirmValidation,
                  errorMessage: errorMessage,
                );
              },
            ),
          ],
        ),
        SizedBox(height: UISizes.height.h32),
        BlocSelector<TechnicianSignUpBloc, TechnicianSignUpState, bool>(
          selector: (state) => state.isEnabled,
          builder: (_, isEnabled) {
            return UIFullFillButton(
              onPressed: () {},
              isFullWidth: true,
              isEnabled: isEnabled,
              backgroundColor: UIColors.primary,
              child: UIText(
                title: context.continuation,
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
              onTap: () {
                context.router.replaceAll([const SignInRoute()]);
              },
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

  void onBirthdaySelectFieldPressed() {
    LogUtils.methodIn();
    DatetimePickerDialog(
      enablePastDates: true,
      initialSelectedDate: DateTime(1970, 01, 01),
    )
      ..initialize(context: context)
      ..show();
  }
}
