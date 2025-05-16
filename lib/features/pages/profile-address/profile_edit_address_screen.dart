import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/data/models/district_model.dart';
import 'package:glasses/data/models/province_model.dart';
import 'package:glasses/data/models/ward_model.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/profile-address/edit-bloc/address_edit_bloc.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/buttons/app_button_style.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/common/flexible_scroll_view.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/textfields/textfields.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:glasses/shared/utils/string_utils.dart';
import 'package:glasses/shared/utils/toast_utils.dart';

@RoutePage()
class ProfileEditAddressScreen extends StatefulWidget {
  final String id;
  const ProfileEditAddressScreen({
    super.key,
    required this.id,
  });

  @override
  State<ProfileEditAddressScreen> createState() =>
      _ProfileEditAddressScreenState();
}

class _ProfileEditAddressScreenState extends State<ProfileEditAddressScreen>
    with AddressDialogDelegate {
  late AddressEditBloc _bloc;
  late TextEditingController _fullNameController;
  late TextEditingController _phoneController;
  late TextEditingController _streetController;

  @override
  void initState() {
    _bloc = featureLocator.get<AddressEditBloc>();
    _phoneController = TextEditingController();
    _streetController = TextEditingController();
    _fullNameController = TextEditingController();
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(InitialAddressEditEvent(
        id: widget.id,
        onSuccess: (entity) {
          _phoneController.text = entity.phone;
          _streetController.text = entity.street ?? '';
          _fullNameController.text = entity.name;
        },
      ));
    });
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      body: Builder(
        builder: (ctx) => BaseView(
          header: const BackTitleHeader(title: "Cập nhật địa chỉ"),
          body: FlexibleScrollView(
            padding: EdgeInsets.all(UISizes.square.r16),
            child: Column(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    UIText(
                      title: context.fullName,
                      titleColor: UIColors.title,
                      fontWeight: FontWeight.w400,
                    ),
                    SizedBox(height: UISizes.square.r8),
                    BlocSelector<AddressEditBloc, AddressEditState, String?>(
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
                SizedBox(height: UISizes.square.r16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    UIText(
                      title: context.phoneNumber,
                      titleColor: UIColors.title,
                      fontWeight: FontWeight.w400,
                    ),
                    SizedBox(height: UISizes.square.r8),
                    BlocSelector<AddressEditBloc, AddressEditState, String?>(
                      selector: (state) => state.phoneMessage,
                      builder: (_, errorMessage) {
                        return UITextField(
                          controller: _phoneController,
                          validator: _onPhoneValidate,
                          errorMessage: errorMessage,
                        );
                      },
                    ),
                  ],
                ),
                SizedBox(height: UISizes.square.r16),
                Row(
                  children: [
                    Flexible(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          UIText(
                            title: context.provinceOrCity,
                            titleColor: UIColors.title,
                            fontWeight: FontWeight.w400,
                          ),
                          SizedBox(height: UISizes.square.r8),
                          UISelectField(
                            value: ctx.select<AddressEditBloc, String?>(
                              (b) => b.state.province,
                            ),
                            onPressed: onProvinceSelectFieldPressed,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: UISizes.square.r16),
                    Flexible(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          UIText(
                            title: context.districtOrCounty,
                            titleColor: UIColors.title,
                            fontWeight: FontWeight.w400,
                          ),
                          SizedBox(height: UISizes.square.r8),
                          UISelectField(
                            value: ctx.select<AddressEditBloc, String?>(
                              (b) => b.state.district,
                            ),
                            onPressed: onDistrictSelectFieldPressed,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: UISizes.square.r16),
                Row(
                  children: [
                    Flexible(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          UIText(
                            title: context.wardOrCommune,
                            titleColor: UIColors.title,
                            fontWeight: FontWeight.w400,
                          ),
                          SizedBox(height: UISizes.square.r8),
                          UISelectField(
                            value: ctx.select<AddressEditBloc, String?>(
                              (b) => b.state.ward,
                            ),
                            onPressed: onWardSelectFieldPressed,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: UISizes.square.r16),
                    Flexible(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          UIText(
                            title: context.specificAddress,
                            titleColor: UIColors.title,
                            fontWeight: FontWeight.w400,
                          ),
                          SizedBox(height: UISizes.square.r8),
                          BlocSelector<AddressEditBloc, AddressEditState,
                              String?>(
                            selector: (state) => state.streetMessage,
                            builder: (_, errorMessage) {
                              return UITextField(
                                controller: _streetController,
                                validator: _onStreetValidate,
                                errorMessage: errorMessage,
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: UISizes.square.r16),
                Row(
                  children: [
                    CustomSwitch(
                      value: ctx.select<AddressEditBloc, bool>((b) {
                        return b.state.isDefault;
                      }),
                      onChanged: (newValue) {
                        _bloc.add(SelectDefaultAddressEvent(
                          isDefault: newValue,
                        ));
                      },
                      width: UISizes.square.r40,
                      height: UISizes.square.r24,
                      activeColor: UIColors.primary,
                      inactiveColor: Colors.grey,
                    ),
                    SizedBox(width: UISizes.square.r8),
                    UIText(
                      title: context.setAsDefaultAddress,
                      titleColor: UIColors.title,
                      fontWeight: FontWeight.w400,
                      titleSize: UISizes.font.sp14,
                    ),
                  ],
                ),
                SizedBox(height: UISizes.square.r28),
                Row(
                  children: [
                    // Flexible(
                    //   child: UIOutlinedButton(
                    //     onPressed: () {
                    //       AddressDeleteConfirmDialog()
                    //         ..initialize(context: context)
                    //         ..show();
                    //     },
                    //     isFullWidth: true,
                    //     style: AppButtonStyle.cancelOutlineButtonStyle,
                    //     child: UIText(
                    //       title: context.deleteAddress,
                    //       titleColor: UIColors.red500,
                    //       fontWeight: FontWeight.w500,
                    //     ),
                    //   ),
                    // ),
                    // SizedBox(width: UISizes.square.r16),
                    Flexible(
                      child: UIFullFillButton(
                        onPressed: onUpdateAddress,
                        isFullWidth: true,
                        backgroundColor: UIColors.primary,
                        child: UIText(
                          title: context.saveEdit,
                          titleColor: UIColors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void onUpdateAddress() {
    String? province = _bloc.state.province;
    String? district = _bloc.state.district;
    String? ward = _bloc.state.ward;

    if (province.isNullOrEmpty ||
        district.isNullOrEmpty ||
        ward.isNullOrEmpty) {
      return;
    }

    _bloc.add(
      EditAddressEvent(
        fullName: _fullNameController.text,
        phoneNumber: _phoneController.text,
        province: province!,
        district: district!,
        ward: ward!,
        street: _streetController.text,
        isDefault: _bloc.state.isDefault,
        onCreateSuccess: () {
          ToastUtils.show(
            context,
            title: context.addAddressSuccessful,
            message:
                "Địa chỉ ${_fullNameController.text} đã được thêm thành công.",
            bgColor: UIColors.green300,
            prColor: UIColors.green500,
          );
          context.router.popForced(true);
        },
        onCreateFailure: () {
          ToastUtils.show(
            context,
            title: context.addAddressFailed,
            message:
                "Địa chỉ ${_fullNameController.text} được thêm không thành công.",
          );
        },
      ),
    );
  }

  /// MARK: - Validation
  String? _onFullNameValidate(String s) {
    String errorMessage = Constants.kEmpty;
    if (s.isEmpty) {
      errorMessage = context.errorEmpty(
        context.fullName.toLowerCase(),
      );
    }
    _bloc.add(ValidateChanged(fullNameMessage: errorMessage));
    return errorMessage;
  }

  String? _onPhoneValidate(String s) {
    String errorMessage = Constants.kEmpty;
    if (s.isEmpty) {
      errorMessage = context.errorEmpty(
        context.phoneNumber.toLowerCase(),
      );
    } else if (!s.isValidPhoneNumber) {
      errorMessage = context.invalidPhone;
    }
    _bloc.add(ValidateChanged(phoneMessage: errorMessage));
    return errorMessage;
  }

  String? _onStreetValidate(String s) {
    String errorMessage = Constants.kEmpty;
    if (s.isEmpty) {
      errorMessage = context.errorEmpty(
        context.address.toLowerCase(),
      );
    }
    _bloc.add(ValidateChanged(streetMessage: errorMessage));
    return errorMessage;
  }

  void onProvinceSelectFieldPressed() {
    AddressDialog(type: AddressType.province)
      ..initialize(context: context)
      ..delegate = this
      ..show();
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
    _bloc.add(SelectDistrictEvent(value: district.name));
  }

  @override
  void onProvinceConfirm(ProvinceModel? province) {
    LogUtils.methodIn(message: "${province?.name}");
    //context.provinceName(province?.name),
    if (province?.name == null || province!.name.isEmpty) {
      return;
    }
    _bloc.add(SelectProvinceEvent(value: province.name));
  }

  @override
  void onWardConfirm(WardModel? ward) {
    if (ward?.name == null || ward!.name.isEmpty) {
      return;
    }
    _bloc.add(SelectWardEvent(value: ward.name));
  }
}
