import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/data/models/district_model.dart';
import 'package:glasses/data/models/province_model.dart';
import 'package:glasses/data/models/ward_model.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/profile-address/bloc/address_created_bloc.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/textfields/textfields.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:glasses/shared/utils/string_utils.dart';
import 'package:glasses/shared/utils/toast_utils.dart';

@RoutePage()
class ProfileAddAddressScreen extends StatefulWidget {
  const ProfileAddAddressScreen({super.key});

  @override
  State<ProfileAddAddressScreen> createState() =>
      _ProfileAddAddressScreenState();
}

class _ProfileAddAddressScreenState extends State<ProfileAddAddressScreen>
    with AddressDialogDelegate {
  late AddressCreatedBloc _bloc;
  late TextEditingController _fullNameController;
  late TextEditingController _phoneController;
  late TextEditingController _streetController;

  @override
  void initState() {
    _bloc = featureLocator.get<AddressCreatedBloc>();
    _phoneController = TextEditingController();
    _streetController = TextEditingController();
    _fullNameController = TextEditingController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      body: Builder(
        builder: (ctx) => BaseView(
          header: BackTitleHeader(title: context.addNewAddress),
          body: SingleChildScrollView(
            child: Container(
              decoration: BoxDecoration(color: UIColors.white),
              margin: EdgeInsets.only(top: UISizes.height.h16),
              padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(vertical: UISizes.height.h16),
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
                        BlocSelector<AddressCreatedBloc, AddressCreatedState,
                            String?>(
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
                        BlocSelector<AddressCreatedBloc, AddressCreatedState,
                            String?>(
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
                    Column(
                      children: [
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
                                    value:
                                        ctx.select<AddressCreatedBloc, String?>(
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
                                    value:
                                        ctx.select<AddressCreatedBloc, String?>(
                                      (b) => b.state.district,
                                    ),
                                    onPressed: onDistrictSelectFieldPressed,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: UISizes.square.r16),
                    Column(
                      children: [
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
                                    value:
                                        ctx.select<AddressCreatedBloc, String?>(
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
                                  BlocSelector<AddressCreatedBloc,
                                      AddressCreatedState, String?>(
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
                      ],
                    ),
                    SizedBox(height: UISizes.square.r16),
                    Row(
                      children: [
                        CustomSwitch(
                          value: ctx.select<AddressCreatedBloc, bool>((b) {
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
                    BlocSelector<AddressCreatedBloc, AddressCreatedState, bool>(
                      selector: (state) => state.isRegisterEnabled,
                      builder: (_, isEnabled) {
                        return UIFullFillButton(
                          onPressed: onRegisterAddress,
                          isFullWidth: true,
                          backgroundColor: UIColors.primary,
                          isEnabled: isEnabled,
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
            ),
          ),
        ),
      ),
    );
  }

  void onRegisterAddress() {
    String? province = _bloc.state.province;
    String? district = _bloc.state.district;
    String? ward = _bloc.state.ward;

    if (province.isNullOrEmpty ||
        district.isNullOrEmpty ||
        ward.isNullOrEmpty) {
      return;
    }

    _bloc.add(
      RegisterAddressEvent(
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
          context.router.push(const ProfileAddressRoute());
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
}
