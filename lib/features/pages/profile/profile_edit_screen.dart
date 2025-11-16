import 'dart:io';

import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/data/datasources/remote/remote_config.dart';
import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/domain/utils/hb_drop_form_field.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/home/bloc/home_bloc.dart';
import 'package:glasses/features/pages/profile/bloc/profile_bloc.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/common/flexible_scroll_view.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/images/border_image.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/textfields/textfields.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:glasses/shared/utils/string_utils.dart';
import 'package:glasses/shared/utils/toast_utils.dart';
import 'package:image_picker/image_picker.dart';

@RoutePage()
class ProfileEditScreen extends StatefulWidget {
  const ProfileEditScreen({super.key});

  @override
  State<ProfileEditScreen> createState() => _ProfileEditScreenState();
}

/// AUTHOR: HoangDang
/// DATE: 28/11/2024
/// DATE - Avatar: 18/1/2025
class _ProfileEditScreenState extends State<ProfileEditScreen> {
  late ProfileBloc _bloc;
  late TextEditingController _usernameController;
  late TextEditingController _fullNameController;
  late TextEditingController _phoneNumberController;
  late TextEditingController _emailController;

  GenderModel initValueDropdown =
      GenderModel(data: Gender.male.name, display: 'Nam giới');
  @override
  void initState() {
    _bloc = featureLocator.get<ProfileBloc>();
    UserModel? profile = _bloc.state.profile;
    _usernameController = TextEditingController(text: profile?.username);
    _fullNameController = TextEditingController(text: profile?.fullName);
    _phoneNumberController = TextEditingController(text: profile?.phone);
    _emailController = TextEditingController(text: profile?.email);
    LogUtils.d("profile?.gender:: ${profile?.gender}");
    initValueDropdown = genderOptions.firstWhere(
      (e) => e.data == profile?.gender,
      orElse: () => GenderModel(
        data: Gender.male.name,
        display: 'Nam giới',
      ),
    );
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
          GenderModel(data: Gender.female.name, display: "Nam giới");
    } else {
      initValueDropdown = GenderModel(data: Gender.other.name, display: "Khác");
    }
    setState(() {});
  }

  Future<void> _pickAvatar() async {
    LogUtils.methodIn();
    final ImagePicker picker = ImagePicker();
    final response = await picker.pickImage(source: ImageSource.gallery);
    if (response == null) {
      return;
    }
    final XFile avatar = response;
    _bloc.add(SelectAvatarImageEvent(file: avatar));
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      header: BackTitleHeader(
        title: context.contactInformation ,
      ),
      body: FlexibleScrollView(
        child: Padding(
          padding: EdgeInsets.all(UISizes.square.r16),
          child: Column(
            children: [
              BlocSelector<ProfileBloc, ProfileState, XFile?>(
                selector: (state) => state.profileImage,
                builder: (_, profileImage) {
                  return Stack(
                    children: [
                      if (profileImage != null) ...[
                        Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: UIColors.primary,
                              width: 2,
                            ),
                          ),
                          padding: EdgeInsets.all(UISizes.square.r4),
                          child: ClipOval(
                            child: Image.file(
                              File(profileImage.path),
                              fit: BoxFit.cover,
                              width: UISizes.square.r88,
                              height: UISizes.square.r88,
                            ),
                          ),
                        ),
                      ],
                       if (profileImage == null) ...[
                         BlocSelector<ProfileBloc, ProfileState, UserModel?>(
                           selector: (state) => state.profile,
                           builder: (_, profile) => Column(
                             children: [
                               if (profile?.avatar != null &&
                                   profile!.avatar!.isNotEmpty &&
                                   profile?.role != UserType.technician.value) ...[
                                 Container(
                                   decoration: BoxDecoration(
                                     shape: BoxShape.circle,
                                     border: Border.all(
                                         color: UIColors.primary, width: 2),
                                   ),
                                   padding: EdgeInsets.all(UISizes.square.r4),
                                   child: ClipOval(
                                     clipBehavior: Clip.hardEdge,
                                     child: BorderImage.network(
                                       heightImage: UISizes.square.r88,
                                       widthImage: UISizes.square.r88,
                                       url:
                                           "${RemoteConfig().kBaseURL}/${profile.avatar}",
                                     ),
                                   ),
                                 ),
                               ],
                               if ((profile?.technicianImages ?? []).isNotEmpty &&
                                   profile?.role == UserType.technician.value) ...[
                                 Container(
                                   decoration: BoxDecoration(
                                     shape: BoxShape.circle,
                                     border: Border.all(
                                         color: UIColors.primary, width: 2),
                                   ),
                                   padding: EdgeInsets.all(UISizes.square.r4),
                                   child: ClipOval(
                                     clipBehavior: Clip.hardEdge,
                                     child: BorderImage.network(
                                       heightImage: UISizes.square.r88,
                                       widthImage: UISizes.square.r88,
                                       url:
                                           "${RemoteConfig().kBaseURL}/${profile?.technicianImages!.first.url}",
                                     ),
                                   ),
                                 ),
                               ],
                               if ((profile?.avatar == null ||
                                       profile!.avatar!.isEmpty ||
                                       profile?.role == UserType.technician.value) &&
                                   (profile?.technicianImages ?? []).isEmpty) ...[
                                 Container(
                                   decoration: BoxDecoration(
                                     shape: BoxShape.circle,
                                     border: Border.all(
                                         color: UIColors.primary, width: 2),
                                   ),
                                   padding: EdgeInsets.all(UISizes.square.r4),
                                   child: SizedBox(
                                     height: UISizes.square.r88,
                                     width: UISizes.square.r88,
                                     child:
                                         SvgPicture.asset(UISvgs.profileOffSvg),
                                   ),
                                 ),
                               ],
                             ],
                           ),
                         ),
                       ],
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: GestureDetector(
                          onTap: _pickAvatar,
                          child: Container(
                            height: UISizes.square.r28,
                            width: UISizes.square.r28,
                            decoration: BoxDecoration(
                              color: UIColors.primary,
                              shape: BoxShape.circle,
                            ),
                            padding: EdgeInsets.all(UISizes.square.r4),
                            child: SvgPicture.asset(UISvgs.cameraSvg),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
              SizedBox(height: UISizes.height.h24),
              Wrap(
                runSpacing: UISizes.height.h16,
                children: [
                  Wrap(
                    runSpacing: UISizes.height.h8,
                    children: [
                      UIText(
                        title: context.username,
                        titleColor: UIColors.title,
                        fontWeight: FontWeight.w400,
                      ),
                      BlocSelector<ProfileBloc, ProfileState, UserModel?>(
                        selector: (state) => state.profile,
                        builder: (_, profile) {
                          _usernameController.text =
                              profile?.username ?? Constants.kEmpty;
                          return UITextField(
                            controller: _usernameController,
                            enabled: false,
                          );
                        },
                      ),
                    ],
                  ),
                  Wrap(
                    runSpacing: UISizes.height.h8,
                    children: [
                      UIText(
                        title: context.fullName,
                        titleColor: UIColors.title,
                        fontWeight: FontWeight.w400,
                      ),
                      BlocSelector<ProfileBloc, ProfileState, String?>(
                        selector: (state) => state.fullNameMessage,
                        builder: (_, errorMessage) {
                          return UITextField(
                            validator: _onFullNameValidate,
                            controller: _fullNameController,
                            errorMessage: errorMessage,
                          );
                        },
                      ),
                    ],
                  ),
                  Wrap(
                    runSpacing: UISizes.height.h8,
                    children: [
                      UIText(
                        title: context.phoneNumber,
                        titleColor: UIColors.title,
                        fontWeight: FontWeight.w400,
                      ),
                      BlocSelector<ProfileBloc, ProfileState, String?>(
                        selector: (state) => state.phoneMessage,
                        builder: (_, errorMessage) {
                          return UITextField(
                            validator: _onPhoneValidate,
                            controller: _phoneNumberController,
                            errorMessage: errorMessage,
                          );
                        },
                      ),
                    ],
                  ),
                  Wrap(
                    runSpacing: UISizes.height.h8,
                    children: [
                      UIText(
                        title: context.email,
                        titleColor: UIColors.title,
                        fontWeight: FontWeight.w400,
                      ),
                      BlocSelector<ProfileBloc, ProfileState, String?>(
                        selector: (state) => state.errorMessage,
                        builder: (_, errorMessage) {
                          return UITextField(
                            validator: _onEmailValidate,
                            controller: _emailController,
                            errorMessage: errorMessage,
                          );
                        },
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Flexible(
                        flex: 2,
                        child: Wrap(
                          runSpacing: UISizes.height.h8,
                          children: [
                            UIText(
                              title: context.gender,
                              titleColor: UIColors.title,
                              fontWeight: FontWeight.w400,
                            ),
                            BlocConsumer<ProfileBloc, ProfileState>(
                              listener: (context, state) =>
                                  state.isInitialLoading,
                              builder: (_, state) {
                                return DropFormField(
                                  selected: initValueDropdown.data,
                                  maxWidth:
                                      MediaQuery.of(context).size.width / 2 -
                                          16.0 -
                                          8.0,
                                  onChanged: getGender,
                                  items: List.generate(
                                    genderOptions.length,
                                    (index) => DropdownMenuItem(
                                      value: genderOptions[index].data,
                                      child: Text(
                                        genderOptions[index].display,
                                        style: const TextStyle(
                                          color: Colors.black,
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
                      SizedBox(width: UISizes.width.w16),
                      Flexible(
                        flex: 3,
                        child: Wrap(
                          runSpacing: UISizes.height.h8,
                          children: [
                            UIText(
                              title: context.birthday,
                              titleColor: UIColors.title,
                              fontWeight: FontWeight.w400,
                            ),
                            BlocSelector<ProfileBloc, ProfileState, DateTime?>(
                              selector: (state) => state.birthday,
                              builder: (_, birthday) {
                                return UICalendarField(
                                  selectedDate: birthday,
                                  onChanged: (datetime) {
                                    _bloc.add(
                                      SelectBirthdayEvent(birthday: datetime),
                                    );
                                  },
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Container(
                    margin: EdgeInsets.only(top: UISizes.square.r8),
                    child: UIFullFillButton(
                      onPressed: _onSubmit,
                      isFullWidth: true,
                      isEnabled: true,
                      backgroundColor: UIColors.primary,
                      child: UIText(
                        title: context.save,
                        titleColor: UIColors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  void _onSubmit() {
    final fullName = _fullNameController.text;
    final email = _emailController.text;
    final phone = _phoneNumberController.text;
    final birthday = _bloc.state.birthday?.toIso8601String();
    final gender = initValueDropdown.data;
    final fullNameValidate = _onFullNameValidate(fullName);
    final genderValidate = _onGenderValidate(gender);
    final emailValidate = _onEmailValidate(email);
    final phoneValidate = _onPhoneValidate(phone);

    if (fullNameValidate.isNullOrEmpty &&
        (birthday != null) &&
        genderValidate.isNullOrEmpty &&
        emailValidate.isNullOrEmpty &&
        phoneValidate.isNullOrEmpty) {
      _bloc.add(ProfileRequestEvent(
        fullName: fullName,
        birth: birthday,
        gender: gender,
        email: email,
        phone: phone,
        onFailure: onRegisterFailure,
        onSuccess: onRegisterSuccess,
      ));
    }
  }

  void onRegisterFailure() {
    ToastUtils.show(
      context,
      message: context.updateInformationFailed,
    );
  }

  void onRegisterSuccess() {
    featureLocator.get<HomeBloc>().add(UpdateProfileEvent());
    ToastUtils.show(
      context,
      title: context.success,
      message: context.updateInformationSuccessful,
      bgColor: UIColors.green300,
      prColor: UIColors.green500,
    );
  }

  /// MARK: - Validation
  String? _onFullNameValidate(String s) {
    String errorMessage = Constants.kEmpty;
    if (s.isEmpty) {
      errorMessage = context.errorEmpty(context.fullName.toLowerCase());
    }
    _bloc.add(ValidateChanged(fullNameMessage: errorMessage));
    return errorMessage;
  }

  String? _onPhoneValidate(String s) {
    String errorMessage = Constants.kEmpty;
    if (s.isEmpty) {
      errorMessage = context.errorEmpty(context.phoneNumber.toLowerCase());
    } else if (!s.isValidPhoneNumber) {
      errorMessage = context.invalidPhone;
    }
    _bloc.add(ValidateChanged(phoneMessage: errorMessage));
    return errorMessage;
  }

  String? _onEmailValidate(String s) {
    String errorMessage = Constants.kEmpty;
    if (!s.isNullOrEmpty && !s.isValidEmail) {
      errorMessage = context.invalidEmail;
    }
    _bloc.add(ValidateChanged(emailMessage: errorMessage));
    return errorMessage;
  }

  String? _onGenderValidate(String s) {
    String errorMessage = Constants.kEmpty;
    _bloc.add(ValidateChanged(genderMessage: errorMessage));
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
}
