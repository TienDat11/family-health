part of 'dialogs.dart';

mixin PaymentAddressAddDialogInterface {
  void onProvinceSelectFieldPressed();
  void onDistrictSelectFieldPressed();
  void onWardSelectFieldPressed();
}

mixin PaymentAddressAddDialogDelegate {
  void onReload();
}

class PaymentAddressAddDialog extends BaseDialog
    with PaymentAddressAddDialogInterface, AddressDialogDelegate {
  late AddressCreatedBloc _bloc;
  late TextEditingController _fullNameController;
  late TextEditingController _phoneController;
  late TextEditingController _streetController;
  PaymentAddressAddDialogDelegate? delegate;
  PaymentAddressAddDialog() {
    _bloc = featureLocator.get<AddressCreatedBloc>();
    _fullNameController = TextEditingController();
    _phoneController = TextEditingController();
    _streetController = TextEditingController();
  }

  @override
  Widget headerBuilder(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            UIText(
              title: context.address,
              titleSize: UISizes.font.sp16,
              fontWeight: FontWeight.w600,
              titleColor: UIColors.text,
            ),
            const Spacer(),
            GestureDetector(
              onTap: () {
                context.router.popForced();
              },
              child: SvgPicture.asset(UISvgs.closeSvg),
            ),
          ],
        ),
        SizedBox(height: UISizes.height.h16),
        Divider(color: UIColors.enableBorder, height: UISizes.height.h1),
      ],
    );
  }

  @override
  Widget contentBuilder(BuildContext context) {
    return AppBlocBuilder(
      bloc: _bloc,
      builder: (ctx, isLoading) {
        return FlexibleScrollView(
          child: Container(
            decoration: BoxDecoration(color: UIColors.white),
            margin: EdgeInsets.only(top: UISizes.height.h16),
            padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
            child: SingleChildScrollView(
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
        );
      },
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

    _bloc.add(RegisterAddressEvent(
      fullName: _fullNameController.text,
      phoneNumber: _phoneController.text,
      province: province!,
      district: district!,
      ward: ward!,
      street: _streetController.text,
      isDefault: _bloc.state.isDefault,
      onCreateSuccess: () {
        contextParent.router.popForced();
        delegate?.onReload();
        ToastUtils.show(
          contextParent,
          title: contextParent.addAddressSuccessful,
          message:
              "Địa chỉ ${_fullNameController.text} đã được thêm thành công.",
          bgColor: UIColors.green300,
          prColor: UIColors.green500,
        );
      },
      onCreateFailure: () {
        ToastUtils.show(
          contextParent,
          title: contextParent.addAddressFailed,
          message:
              "Địa chỉ ${_fullNameController.text} được thêm không thành công.",
        );
      },
    ));
  }

  @override
  void onDistrictSelectFieldPressed() {
    LogUtils.d("_bloc.state.province:: ${_bloc.state.province}");
    if (_bloc.state.province == null) {
      ToastUtils.show(
        contextParent,
        message: contextParent.pleaseSelectProvinceOrCity,
      );
      return;
    }
    AddressDialog(
      type: AddressType.district,
      provinceName: _bloc.state.province,
    )
      ..initialize(context: contextParent)
      ..delegate = this
      ..show();
  }

  @override
  void onProvinceSelectFieldPressed() {
    AddressDialog(type: AddressType.province)
      ..initialize(context: contextParent)
      ..delegate = this
      ..show();
  }

  @override
  void onWardSelectFieldPressed() {
    if (_bloc.state.province == null) {
      ToastUtils.show(
        contextParent,
        message: contextParent.pleaseSelectProvinceOrCity,
      );
      return;
    }
    if (_bloc.state.district == null) {
      ToastUtils.show(
        contextParent,
        message: contextParent.pleaseSelectDistrictOrCounty,
      );
      return;
    }
    AddressDialog(
      type: AddressType.ward,
      provinceName: _bloc.state.province,
      districtName: _bloc.state.district,
    )
      ..initialize(context: contextParent)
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
      errorMessage = contextParent.errorEmpty(
        contextParent.fullName.toLowerCase(),
      );
    }
    _bloc.add(ValidateChanged(fullNameMessage: errorMessage));
    return errorMessage;
  }

  String? _onStreetValidate(String s) {
    String errorMessage = Constants.kEmpty;
    if (s.isEmpty) {
      errorMessage = contextParent.errorEmpty(
        "Địa chỉ".toLowerCase(),
      );
    }
    _bloc.add(ValidateChanged(streetMessage: errorMessage));
    return errorMessage;
  }

  String? _onPhoneValidate(String s) {
    String errorMessage = Constants.kEmpty;
    if (s.isEmpty) {
      errorMessage = contextParent.errorEmpty(
        contextParent.phoneNumber.toLowerCase(),
      );
    } else if (!s.isValidPhoneNumber) {
      errorMessage = contextParent.invalidPhone;
    }
    _bloc.add(ValidateChanged(phoneMessage: errorMessage));
    return errorMessage;
  }
}

class CustomSwitch extends StatefulWidget {
  final bool value;
  final ValueChanged<bool> onChanged;
  final Color activeColor;
  final Color inactiveColor;
  final double width;
  final double height;

  const CustomSwitch({
    Key? key,
    required this.value,
    required this.onChanged,
    this.activeColor = Colors.green,
    this.inactiveColor = Colors.grey,
    this.width = 60.0,
    this.height = 30.0,
  }) : super(key: key);

  @override
  _CustomSwitchState createState() => _CustomSwitchState();
}

class _CustomSwitchState extends State<CustomSwitch> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        widget.onChanged(!widget.value);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: widget.width,
        height: widget.height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.0),
          color: widget.value ? widget.activeColor : widget.inactiveColor,
        ),
        child: Stack(
          children: [
            AnimatedPositioned(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeIn,
              left: widget.value ? widget.width - widget.height : 0,
              child: Container(
                margin: EdgeInsets.all(widget.height * 0.1),
                width: widget.height * 0.8,
                height: widget.height * 0.8,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
