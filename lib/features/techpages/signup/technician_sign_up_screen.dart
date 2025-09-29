import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:glasses/data/models/district_model.dart';
import 'package:glasses/data/models/province_model.dart';
import 'package:glasses/data/models/ward_model.dart';
import 'package:glasses/domain/utils/hb_drop_form_field.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/enums/enums.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_fonts.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/techpages/signup/bloc/technician_sign_up_bloc.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/labels/ui_required_text.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/textfields/textfields.dart';
import 'package:glasses/features/widgets/textfields/ui_custom_date_picker.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:glasses/shared/utils/string_utils.dart';
import 'package:glasses/shared/utils/toast_utils.dart';
import 'package:image_picker/image_picker.dart';
import 'package:glasses/shared/utils/datetime_utils.dart';

@RoutePage()
class TechnicianSignUpScreen extends StatefulWidget {
  const TechnicianSignUpScreen({super.key});

  @override
  State<TechnicianSignUpScreen> createState() => _TechnicianSignUpScreenState();
}

/// AUTHOR: HoangDang
/// DATE: 19/11/2024
class _TechnicianSignUpScreenState extends State<TechnicianSignUpScreen>
    with WidgetsBindingObserver, AddressDialogDelegate {
  late TechnicianSignUpBloc _bloc;

  late TextEditingController _fullNameController;
  late TextEditingController _phoneController;
  late TextEditingController _emailController;
  late TextEditingController _describeYourselfController;
  late TextEditingController _specificAddressController;
  late TextEditingController _referralCodeController;
  late TextEditingController _passwordController;
  late TextEditingController _passwordConfirmController;

  GenderModel initValueDropdown =
      GenderModel(data: Gender.male.name, display: 'Nam giới');

  @override
  void initState() {
    _bloc = featureLocator.get<TechnicianSignUpBloc>();
    _fullNameController = TextEditingController();
    _phoneController = TextEditingController();
    _emailController = TextEditingController();
    _describeYourselfController = TextEditingController();
    _specificAddressController = TextEditingController();
    _referralCodeController = TextEditingController();
    _passwordController = TextEditingController();
    _passwordConfirmController = TextEditingController();
    super.initState();
  }

  List<GenderModel> genderOptions = [
    GenderModel(data: Gender.male.name, display: "Nam giới"),
    GenderModel(data: Gender.female.name, display: "Nữ giới"),
    GenderModel(data: Gender.other.name, display: "Khác"),
  ];
  void getGender(String value) {
    if (value == 'male') {
      initValueDropdown =
          GenderModel(data: Gender.male.name, display: "Nam giới");
    } else if (value == 'female') {
      initValueDropdown =
          GenderModel(data: Gender.female.name, display: "Nữ giới");
    } else {
      initValueDropdown = GenderModel(data: Gender.other.name, display: "Khác");
    }
    _bloc.add(ValidateChanged(gender: value, genderMessage: ''));
    setState(() {});
  }

  Future<void> _pickAvatar() async {
    final ImagePicker picker = ImagePicker();
    final response = await picker.pickMultiImage(limit: 6);
    if (response.isEmpty) {
      return;
    }
    final List<XFile> profileImages = response;
    _bloc.add(SelectProfileImageEvent(files: profileImages));
  }

  Future<void> _pickFrontCCCD() async {
    final ImagePicker picker = ImagePicker();
    final response = await picker.pickImage(source: ImageSource.gallery);
    if (response == null) {
      return;
    }
    _bloc.add(SelectCCCDImageEvent(front: response));
  }

  Future<void> _pickBackCCCD() async {
    final ImagePicker picker = ImagePicker();
    final response = await picker.pickImage(source: ImageSource.gallery);
    if (response == null) {
      return;
    }
    _bloc.add(SelectCCCDImageEvent(back: response));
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
          title: context.becomeFamilyHealthTechnician,
          titleColor: UIColors.primary,
          titleSize: UISizes.font.sp17,
          fontWeight: FontWeight.w700,
        ),
        SizedBox(height: UISizes.height.h16),
        Align(
          alignment: Alignment.centerLeft,
          child: UIText(
            titleSize: UISizes.font.sp15,
            title: context.profilePicture,
            titleColor: UIColors.title,
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: UISizes.height.h16),
        BlocSelector<TechnicianSignUpBloc, TechnicianSignUpState, List<XFile>>(
          selector: (state) => state.profileImages,
          builder: (_, profileImages) {
            return GridView.builder(
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: UISizes.height.h16,
                crossAxisSpacing: UISizes.width.w12,
              ),
              itemCount: 6,
              itemBuilder: (context, idx) {
                if (idx < profileImages.length && idx < 5) {
                  final xFile = profileImages.elementAt(idx);
                  if (idx == 4) {
                    return Stack(
                      children: [
                        Container(
                          height: double.maxFinite,
                          width: double.maxFinite,
                          clipBehavior: Clip.hardEdge,
                          decoration: BoxDecoration(
                            borderRadius:
                                BorderRadius.circular(UISizes.square.r8),
                          ),
                          child: Image.file(
                            File(xFile.path),
                            fit: BoxFit.cover,
                          ),
                        ),
                        Container(
                          height: double.maxFinite,
                          width: double.maxFinite,
                          clipBehavior: Clip.hardEdge,
                          decoration: BoxDecoration(
                            color: UIColors.black.withOpacity(0.5),
                            borderRadius:
                                BorderRadius.circular(UISizes.square.r8),
                          ),
                          alignment: Alignment.center,
                          child: UIText(
                            title: context
                                .extraProfileImages(profileImages.length - 5),
                            titleColor: UIColors.white,
                            fontWeight: FontWeight.w700,
                            titleSize: UISizes.font.sp24,
                            fontFamily: UIFonts.oswald,
                          ),
                        ),
                      ],
                    );
                  }
                  return Container(
                    clipBehavior: Clip.hardEdge,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(UISizes.square.r8),
                    ),
                    child: Image.file(
                      File(xFile.path),
                      fit: BoxFit.cover,
                    ),
                  );
                }
                return GestureDetector(
                  onTap: _pickAvatar,
                  child: SvgPicture.asset(
                    UISvgs.ktvBodyImage,
                  ),
                );
              },
            );
          },
        ),
        SizedBox(height: UISizes.height.h16),
        Align(
          alignment: Alignment.centerLeft,
          child: UIText(
            titleSize: UISizes.font.sp15,
            title: context.note,
            titleColor: UIColors.red400,
            fontWeight: FontWeight.w400,
          ),
        ),
        Align(
          alignment: Alignment.centerLeft,
          child: UIText(
            titleSize: UISizes.font.sp15,
            title: context.noSelfPhoto,
            titleColor: UIColors.red400,
            fontWeight: FontWeight.w400,
          ),
        ),
        Align(
          alignment: Alignment.centerLeft,
          child: UIText(
            titleSize: UISizes.font.sp15,
            title: context.imageSizeLimit5MB,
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
                  keyboardType: TextInputType.name,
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
            BlocSelector<TechnicianSignUpBloc, TechnicianSignUpState, String?>(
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
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  UIRequiredText(
                    title: context.birthYear,
                    titleColor: UIColors.title,
                    fontWeight: FontWeight.w400,
                  ),
                  SizedBox(height: UISizes.height.h8),
                  BlocBuilder<TechnicianSignUpBloc, TechnicianSignUpState>(
                    buildWhen: (previous, current) =>
                        previous.birthday != current.birthday,
                    builder: (context, state) {
                      return SizedBox(
                        width: double.infinity,
                        height: UISizes.height.h48,
                        child: CustomDatePicker(
                          key: const Key('custom_date_picker'),
                          initialDate: state.birthday,
                          onChanged: (value) {
                            _bloc.add(SelectBirthdayEvent(birthday: value));
                            print('[DEBUG] Nhận từ CustomDatePicker: $value');
                          },
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            SizedBox(width: UISizes.width.w16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  UIRequiredText(
                    title: context.gender,
                    titleColor: UIColors.title,
                    fontWeight: FontWeight.w400,
                  ),
                  SizedBox(height: UISizes.height.h8),
                  BlocSelector<TechnicianSignUpBloc, TechnicianSignUpState,
                      String?>(
                    selector: (state) => state.genderMessage,
                    builder: (_, errorMessage) {
                      return SizedBox(
                        width: double.infinity,
                        height: UISizes.height.h48,
                        child: DropFormField(
                          errorMessage: errorMessage,
                          selected: initValueDropdown.data,
                          onChanged: getGender,
                          items: List.generate(
                            genderOptions.length,
                            (index) => DropdownMenuItem(
                              value: genderOptions[index].data,
                              child: Text(
                                genderOptions[index].display,
                                style: const TextStyle(color: Colors.black),
                              ),
                            ),
                          ),
                        ),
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
              title: context.email,
              titleColor: UIColors.title,
              fontWeight: FontWeight.w400,
            ),
            BlocSelector<TechnicianSignUpBloc, TechnicianSignUpState, String?>(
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
            UIText(
              title: context.yourselfDescription,
              titleColor: UIColors.title,
              fontWeight: FontWeight.w400,
            ),
            UITextField(
              keyboardType: TextInputType.name,
              maxLines: 4,
              controller: _describeYourselfController,
            ),
          ],
        ),
        SizedBox(height: UISizes.height.h16),
        Align(
          alignment: Alignment.centerLeft,
          child: UIText(
            titleSize: UISizes.font.sp15,
            title: context.currentAddress,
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
                    title: context.provinceOrCity,
                    titleColor: UIColors.title,
                    fontWeight: FontWeight.w400,
                  ),
                  BlocSelector<TechnicianSignUpBloc, TechnicianSignUpState,
                      String?>(
                    selector: (state) => state.province,
                    builder: (_, province) {
                      return UISelectField(
                        value: province,
                        onPressed: onProvinceSelectFieldPressed,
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
                    title: context.districtOrCounty,
                    titleColor: UIColors.title,
                    fontWeight: FontWeight.w400,
                  ),
                  BlocSelector<TechnicianSignUpBloc, TechnicianSignUpState,
                      String?>(
                    selector: (state) => state.district,
                    builder: (_, district) {
                      return UISelectField(
                        value: district,
                        onPressed: onDistrictSelectFieldPressed,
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
                    title: context.wardOrCommune,
                    titleColor: UIColors.title,
                    fontWeight: FontWeight.w400,
                  ),
                  BlocSelector<TechnicianSignUpBloc, TechnicianSignUpState,
                      String?>(
                    selector: (state) => state.ward,
                    builder: (_, ward) {
                      return UISelectField(
                        value: ward,
                        onPressed: onWardSelectFieldPressed,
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
                    title: context.specificAddress,
                    titleColor: UIColors.title,
                    fontWeight: FontWeight.w400,
                  ),
                  BlocSelector<TechnicianSignUpBloc, TechnicianSignUpState,
                      String?>(
                    selector: (state) => state.streetMessage,
                    builder: (_, errorMessage) {
                      return UITextField(
                        keyboardType: TextInputType.name,
                        controller: _specificAddressController,
                        validator: _onSpecificAddressValidate,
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
            UITextField(
              keyboardType: TextInputType.name,
              controller: _referralCodeController,
            ),
          ],
        ),
        SizedBox(height: UISizes.height.h16),
        Align(
          alignment: Alignment.centerLeft,
          child: UIText(
            title: context.citizenIdImage,
            titleSize: UISizes.font.sp15,
            titleColor: UIColors.title,
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: UISizes.height.h6),
        Align(
          alignment: Alignment.centerLeft,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                BlocSelector<TechnicianSignUpBloc, TechnicianSignUpState,
                    XFile?>(
                  selector: (state) => state.frontCccdImage,
                  builder: (_, file) {
                    if (file == null) {
                      return GestureDetector(
                        onTap: _pickFrontCCCD,
                        child: SizedBox(
                          height: UISizes.height.h100,
                          width: UISizes.width.w150,
                          child: SvgPicture.asset(
                            UISvgs.ktvCccd,
                          ),
                        ),
                      );
                    }
                    return GestureDetector(
                      onTap: _pickFrontCCCD,
                      child: Container(
                        clipBehavior: Clip.hardEdge,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                            UISizes.square.r12,
                          ),
                        ),
                        height: UISizes.height.h100,
                        width: UISizes.width.w150,
                        child: Image.file(
                          File(file.path),
                          fit: BoxFit.cover,
                        ),
                      ),
                    );
                  },
                ),
                SizedBox(width: UISizes.width.w16),
                BlocSelector<TechnicianSignUpBloc, TechnicianSignUpState,
                    XFile?>(
                  selector: (state) => state.backCccdImage,
                  builder: (_, file) {
                    if (file == null) {
                      return GestureDetector(
                        onTap: _pickBackCCCD,
                        child: SizedBox(
                          height: UISizes.height.h100,
                          width: UISizes.width.w150,
                          child: SvgPicture.asset(
                            UISvgs.ktvCccd,
                          ),
                        ),
                      );
                    }
                    return GestureDetector(
                      onTap: _pickBackCCCD,
                      child: Container(
                        clipBehavior: Clip.hardEdge,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                            UISizes.square.r12,
                          ),
                        ),
                        height: UISizes.height.h100,
                        width: UISizes.width.w150,
                        child: Image.file(
                          File(file.path),
                          fit: BoxFit.cover,
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: UISizes.height.h16),
        Align(
          alignment: Alignment.centerLeft,
          child: UIText(
            titleSize: UISizes.font.sp15,
            title: context.citizenIdHint,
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
            BlocSelector<TechnicianSignUpBloc, TechnicianSignUpState, String?>(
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
        SizedBox(height: UISizes.height.h32),
        BlocSelector<TechnicianSignUpBloc, TechnicianSignUpState, bool>(
          selector: (state) => state.isEnabled,
          builder: (_, isEnabled) {
            return UIFullFillButton(
              onPressed: onRegister,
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

  void onBirthdaySelectFieldPressed() {
    LogUtils.methodIn();
    DatetimePickerDialog(
      enablePastDates: true,
      initialSelectedDate: DateTime(1970, 01, 01),
    )
      ..initialize(context: context)
      ..show();
  }

  void onRegister() {
    final fullName = _fullNameController.text;
    final phoneNumber = _phoneController.text;
    final birthday = _bloc.state.birthday?.toIso8601String();
    final gender = initValueDropdown.data;
    final email = _emailController.text;
    final describeYourself = _describeYourselfController.text;
    final specificAddress = _specificAddressController.text;
    final province = _bloc.state.province;
    final district = _bloc.state.district;
    final ward = _bloc.state.ward;
    final referral = _referralCodeController.text;
    final password = _passwordController.text;
    final confirmPassword = _passwordConfirmController.text;

    final fullNameValidate = _onFullNameValidate(fullName);
    final phoneValidate = _onPhoneValidate(phoneNumber);
    final genderValidate = _onGenderValidate(gender);
    final emailValidate = _onEmailValidate(email);
    final specificAddressValidate = _onSpecificAddressValidate(specificAddress);
    final referralValidate = _onReferralValidation(referral);
    final passwordValidate = _onPasswordValidation(password);
    final confirmPassValidate = _onPasswordConfirmValidation(confirmPassword);

    if (_bloc.state.frontCccdImage == null ||
        _bloc.state.backCccdImage == null) {
      ToastUtils.show(
        context,
        message: context.pleaseAddIDCardImage,
      );
      return;
    }

    if (_bloc.state.profileImages.isEmpty) {
      ToastUtils.show(
        context,
        message: context.pleaseAddSelfImage,
      );
      return;
    }

    if (fullNameValidate.isNullOrEmpty &&
        phoneValidate.isNullOrEmpty &&
        (birthday != null) &&
        genderValidate.isNullOrEmpty &&
        emailValidate.isNullOrEmpty &&
        !province.isNullOrEmpty &&
        !district.isNullOrEmpty &&
        !ward.isNullOrEmpty &&
        specificAddressValidate.isNullOrEmpty &&
        referralValidate.isNullOrEmpty &&
        passwordValidate.isNullOrEmpty &&
        confirmPassValidate.isNullOrEmpty) {
      _bloc.add(TechnicianRegisterRequestEvent(
        fullName: fullName,
        phoneNumber: phoneNumber,
        birth: birthday,
        gender: gender,
        email: email,
        describeYourself: describeYourself,
        city: province!,
        district: district!,
        ward: ward!,
        specificAddress: specificAddress,
        referral: referral,
        password: password,
        frontCCCD: _bloc.state.frontCccdImage!,
        backCCCD: _bloc.state.backCccdImage!,
        profileImages: _bloc.state.profileImages,
        onSignUpFailure: onRegisterFailure,
        onSignUpSuccess: onRegisterSuccess,
      ));
    }
  }

  void onRegisterFailure() {
    ToastUtils.show(
      context,
      message: context.accountRegistrationFailed,
    );
  }

  void onRegisterSuccess(String id) {
    ToastUtils.show(
      context,
      title: context.accountRegistrationSuccessful,
      message: context.registrationSuccessfulPleaseProceedToAccountVerification,
      bgColor: UIColors.green300,
      prColor: UIColors.green500,
    );
    context.router.replaceAll([
      EnterOTPRoute(
        id: id,
        screenType: OTPScreenType.technician,
        email: _emailController.text,
        phoneNumber: _phoneController.text,
      ),
    ]);
  }

  void onSignInNowPressed() {
    context.router.replaceAll([const SignInRoute()]);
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

  String? _onEmailValidate(String s) {
    String errorMessage = Constants.kEmpty;
    if (!s.isNullOrEmpty && !s.isValidEmail) {
      errorMessage = context.invalidEmail;
    }
    _bloc.add(ValidateChanged(emailMessage: errorMessage, email: s));
    return errorMessage;
  }

  String? _onYearValidate(String s) {
    String errorMessage = Constants.kEmpty;
    if (s.isEmpty) {
      errorMessage = context.errorEmpty(context.fullName.toLowerCase());
    }
    _bloc.add(ValidateChanged(yearMessage: errorMessage));
    return errorMessage;
  }

  String? _onGenderValidate(String s) {
    String errorMessage = Constants.kEmpty;
    _bloc.add(ValidateChanged(genderMessage: errorMessage));
    return errorMessage;
  }

  String? _onSpecificAddressValidate(String s) {
    String errorMessage = Constants.kEmpty;
    if (s.isEmpty) {
      errorMessage = context.errorEmpty(context.fullName.toLowerCase());
    }
    _bloc.add(ValidateChanged(
        specificAddressMessage: errorMessage, specificAddress: s));
    return errorMessage;
  }

  String? _onReferralValidation(String s) {
    String errorMessage = Constants.kEmpty;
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

  void onDistrictSelectFieldPressed() {
    if (_bloc.state.province == null) {
      ToastUtils.show(
        context,
        message: context.pleaseSelectProvinceOrCity,
      );
      return;
    }
    AddressDialog(
      type: AddressType.district,
      provinceName: _bloc.state.province,
    )
      ..initialize(context: context)
      ..delegate = this
      ..show();
  }

  void onProvinceSelectFieldPressed() {
    AddressDialog(type: AddressType.province)
      ..initialize(context: context)
      ..delegate = this
      ..show();
  }

  void onWardSelectFieldPressed() {
    if (_bloc.state.province == null) {
      ToastUtils.show(
        context,
        message: context.pleaseSelectProvinceOrCity,
      );
      return;
    }
    if (_bloc.state.district == null) {
      ToastUtils.show(
        context,
        message: context.pleaseSelectDistrictOrCounty,
      );
      return;
    }
    AddressDialog(
      type: AddressType.ward,
      provinceName: _bloc.state.province,
      districtName: _bloc.state.district,
    )
      ..initialize(context: context)
      ..delegate = this
      ..show();
  }

  @override
  void onDistrictConfirm(DistrictModel? district) {
    if (district?.name == null || district!.name.isEmpty) {
      return;
    }
    _bloc.add(SelectDistrictEvent(district: district.name));
  }

  @override
  void onProvinceConfirm(ProvinceModel? province) {
    LogUtils.methodIn(
      message: context.provinceName(province!.name),
    );
    if (province?.name == null || province!.name.isEmpty) {
      return;
    }
    _bloc.add(SelectProvinceEvent(province: province.name));
  }

  @override
  void onWardConfirm(WardModel? ward) {
    if (ward?.name == null || ward!.name.isEmpty) {
      return;
    }
    _bloc.add(SelectWardEvent(ward: ward.name));
  }
}
