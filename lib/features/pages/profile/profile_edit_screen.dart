import 'package:auto_route/annotations.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/profile/bloc/profile_bloc.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/common/flexible_scroll_view.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/images/border_image.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/textfields/textfields.dart';
import 'package:glasses/shared/constants/constants.dart';

@RoutePage()
class ProfileEditScreen extends StatefulWidget {
  const ProfileEditScreen({super.key});

  @override
  State<ProfileEditScreen> createState() => _ProfileEditScreenState();
}

class _ProfileEditScreenState extends State<ProfileEditScreen> {
  late ProfileBloc _bloc;
  late TextEditingController _usernameController;
  late TextEditingController _fullNameController;
  late TextEditingController _phoneNumberController;
  late TextEditingController _emailController;
  late TextEditingController _genderController;
  late TextEditingController _birthdayController;

  @override
  void initState() {
    _bloc = featureLocator.get<ProfileBloc>();
    super.initState();
    _usernameController = TextEditingController();
    _fullNameController = TextEditingController();
    _phoneNumberController = TextEditingController();
    _emailController = TextEditingController();
    _genderController = TextEditingController();
    _birthdayController = TextEditingController();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(ProfileEventInitialize());
    });
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      header: const BackTitleHeader(title: "Thông tin liên hệ"),
      body: FlexibleScrollView(
        child: Padding(
          padding: EdgeInsets.all(UISizes.square.r16),
          child: Column(
            children: [
              Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: UIColors.primary, width: 2),
                    ),
                    padding: EdgeInsets.all(UISizes.square.r4),
                    child: BorderImage.network(
                      url: null,
                      heightImage: UISizes.square.r88,
                      widthImage: UISizes.square.r88,
                      borderRadius: UISizes.square.r44,
                    ),
                  ),
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: GestureDetector(
                      onTap: () {},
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
                      BlocSelector<ProfileBloc, ProfileState, UserModel?>(
                        selector: (state) => state.profile,
                        builder: (_, profile) {
                          _fullNameController.text =
                              profile?.fullName ?? Constants.kEmpty;
                          return UITextField(
                            controller: _fullNameController,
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
                      BlocSelector<ProfileBloc, ProfileState, UserModel?>(
                        selector: (state) => state.profile,
                        builder: (_, profile) {
                          _phoneNumberController.text =
                              profile?.phone ?? Constants.kEmpty;
                          return UITextField(
                            controller: _phoneNumberController,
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
                      BlocSelector<ProfileBloc, ProfileState, UserModel?>(
                        selector: (state) => state.profile,
                        builder: (_, profile) {
                          _emailController.text =
                              profile?.email ?? Constants.kEmpty;
                          return UITextField(
                            controller: _emailController,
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
                              title: context.email,
                              titleColor: UIColors.title,
                              fontWeight: FontWeight.w400,
                            ),
                            BlocSelector<ProfileBloc, ProfileState, UserModel?>(
                              selector: (state) => state.profile,
                              builder: (_, profile) {
                                _genderController.text =
                                    profile?.gender ?? Constants.kEmpty;
                                return UISelectField(
                                  controller: _genderController,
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
                              title: context.email,
                              titleColor: UIColors.title,
                              fontWeight: FontWeight.w400,
                            ),
                            BlocSelector<ProfileBloc, ProfileState, UserModel?>(
                              selector: (state) => state.profile,
                              builder: (_, profile) {
                                _genderController.text =
                                    profile?.gender ?? Constants.kEmpty;
                                return UICalendarField(
                                  selectedDate: DateTime.now(),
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
                      onPressed: () {
                        ProfileEditSuccessDialog()
                          ..initialize(context: context)
                          ..show();
                      },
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
}
