part of 'dialogs.dart';

class ChangeCurrentAddressDialog extends BaseDialog implements AddressDialogDelegate {
  late home.HomeBloc _bloc;
  late TextEditingController _streetController;

  ChangeCurrentAddressDialog() {
    _bloc = featureLocator.get<home.HomeBloc>();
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
              title: context.changeCurrentAddress,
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
    return BlocBuilder<home.HomeBloc, home.HomeState>(
      bloc: _bloc,
      builder: (context, state) {
        final defaultAddress = state.defaultAddress;
        
        if (defaultAddress != null) {
          _streetController.text = defaultAddress.street ?? '';
        }

        return FlexibleScrollView(
          child: Container(
            decoration: BoxDecoration(color: UIColors.white),
            margin: EdgeInsets.only(top: UISizes.height.h16),
            padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
            child: Column(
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
                            value: defaultAddress?.province,
                            onPressed: () => _onProvinceSelectFieldPressed(context),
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
                            value: defaultAddress?.district,
                            onPressed: () => _onDistrictSelectFieldPressed(context),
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
                            value: defaultAddress?.ward,
                            onPressed: () => _onWardSelectFieldPressed(context),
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
                          UITextField(
                            controller: _streetController,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: UISizes.square.r16),
                Row(
                  children: [
                    Switch(
                      value: true,
                      onChanged: (newValue) {
                        // Handle switch change
                      },
                      activeColor: UIColors.primary,
                      inactiveThumbColor: Colors.grey,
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
                UIFullFillButton(
                  onPressed: () {
                    context.router.popForced();
                  },
                  isFullWidth: true,
                  backgroundColor: UIColors.primary,
                  child: UIText(
                    title: context.confirm,
                    titleColor: UIColors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _onProvinceSelectFieldPressed(BuildContext context) {
    AddressDialog(type: AddressType.province)
      ..initialize(context: context)
      ..delegate = this
      ..show();
  }

  void _onDistrictSelectFieldPressed(BuildContext context) {
    final state = _bloc.state;
    if (state.defaultAddress?.province == null) {
      ToastUtils.show(
        context,
        message: context.pleaseSelectProvinceOrCity,
      );
      return;
    }
    AddressDialog(
      type: AddressType.district,
      provinceName: state.defaultAddress!.province,
    )
      ..initialize(context: context)
      ..delegate = this
      ..show();
  }

  void _onWardSelectFieldPressed(BuildContext context) {
    final state = _bloc.state;
    if (state.defaultAddress?.province == null) {
      ToastUtils.show(
        context,
        message: context.pleaseSelectProvinceOrCity,
      );
      return;
    }
    if (state.defaultAddress?.district == null) {
      ToastUtils.show(
        context,
        message: context.pleaseSelectDistrictOrCounty,
      );
      return;
    }
    AddressDialog(
      type: AddressType.ward,
      provinceName: state.defaultAddress!.province,
      districtName: state.defaultAddress!.district,
    )
      ..initialize(context: context)
      ..delegate = this
      ..show();
  }

  @override
  void onProvinceConfirm(ProvinceModel? province) {
    // Handle province selection
  }

  @override
  void onDistrictConfirm(DistrictModel? district) {
    // Handle district selection
  }

  @override
  void onWardConfirm(WardModel? ward) {
    // Handle ward selection
  }
}
