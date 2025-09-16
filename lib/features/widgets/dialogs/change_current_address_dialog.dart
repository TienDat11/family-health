part of 'dialogs.dart';

class ChangeCurrentAddressDialog extends BaseDialog implements AddressDialogDelegate {
  late home.HomeBloc _bloc;
  late TextEditingController _streetController;
  final ValueNotifier<int> _refresh = ValueNotifier<int>(0);
  ProvinceModel? _provinceSelected;
  DistrictModel? _districtSelected;
  WardModel? _wardSelected;
  String? _provinceNameStr;
  String? _districtNameStr;
  String? _wardNameStr;
  bool _setAsDefault = true;
  late final GetLocationAddressUseCase _getLocationAddress;

  ChangeCurrentAddressDialog() {
    _bloc = featureLocator.get<home.HomeBloc>();
    _streetController = TextEditingController();
    _getLocationAddress = featureLocator.get<GetLocationAddressUseCase>();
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
              onTap: () => context.router.popForced(),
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
    return ValueListenableBuilder<int>(
      valueListenable: _refresh,
      builder: (context, _, __) {
        return BlocBuilder<home.HomeBloc, home.HomeState>(
          bloc: _bloc,
          builder: (context, state) {
            final d = state.defaultAddress;
            final provinceName = _provinceSelected?.name ?? _provinceNameStr ?? d?.province;
            final districtName = _districtSelected?.name ?? _districtNameStr ?? d?.district;
            final wardName = _wardSelected?.name ?? _wardNameStr ?? d?.ward;
            if (d != null && _streetController.text.isEmpty) {
              _streetController.text = d.street ?? '';
            }
            return FlexibleScrollView(
              child: Container(
                decoration: BoxDecoration(color: UIColors.white),
                margin: EdgeInsets.only(top: UISizes.height.h16),
                padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: () async => await _useCurrentLocation(context),
                      child: Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(UISizes.square.r12),
                        decoration: BoxDecoration(
                          color: UIColors.gray200,
                          borderRadius: BorderRadius.circular(UISizes.square.r12),
                          border: Border.all(color: UIColors.enableBorder),
                        ),
                        child: Row(
                          children: [
                            SvgPicture.asset(UISvgs.mapSvg, height: UISizes.height.h20),
                            SizedBox(width: UISizes.square.r8),
                            Expanded(child: UIText(title: context.useCurrentLocation, titleColor: UIColors.text, fontWeight: FontWeight.w500)),
                            Icon(Icons.chevron_right, color: UIColors.text),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: UISizes.square.r16),
                    Row(
                      children: [
                        Flexible(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              UIText(title: context.provinceOrCity, titleColor: UIColors.title, fontWeight: FontWeight.w400),
                              SizedBox(height: UISizes.square.r8),
                              UISelectField(
                                value: provinceName,
                                onPressed: () => _onProvinceSelectFieldPressed(
                                  context,
                                  selectedName: provinceName,
                                  fullAddressText: d?.address,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: UISizes.square.r16),
                        Flexible(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              UIText(title: context.districtOrCounty, titleColor: UIColors.title, fontWeight: FontWeight.w400),
                              SizedBox(height: UISizes.square.r8),
                              UISelectField(
                                value: districtName,
                                onPressed: () => _onDistrictSelectFieldPressed(
                                  context,
                                  selectedName: districtName,
                                  fullAddressText: d?.address,
                                ),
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
                              UIText(title: context.wardOrCommune, titleColor: UIColors.title, fontWeight: FontWeight.w400),
                              SizedBox(height: UISizes.square.r8),
                              UISelectField(
                                value: wardName,
                                onPressed: () => _onWardSelectFieldPressed(
                                  context,
                                  selectedName: wardName,
                                  fullAddressText: d?.address,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: UISizes.square.r16),
                        Flexible(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              UIText(title: context.specificAddress, titleColor: UIColors.title, fontWeight: FontWeight.w400),
                              SizedBox(height: UISizes.square.r8),
                              UISafeTextField(controller: _streetController),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: UISizes.square.r16),
                    Row(
                      children: [
                        Switch(
                          value: _setAsDefault,
                          onChanged: (v) { _setAsDefault = v; _refresh.value++; },
                          activeColor: UIColors.primary,
                          inactiveThumbColor: Colors.grey,
                        ),
                        SizedBox(width: UISizes.square.r8),
                        UIText(title: context.setAsDefaultAddress, titleColor: UIColors.title, fontWeight: FontWeight.w400, titleSize: UISizes.font.sp14),
                      ],
                    ),
                    SizedBox(height: UISizes.square.r28),
                    UIFullFillButton(
                      onPressed: () { context.router.popForced(); },
                      isFullWidth: true,
                      backgroundColor: UIColors.primary,
                      child: UIText(title: context.confirm, titleColor: UIColors.white, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _onProvinceSelectFieldPressed(BuildContext context, {String? selectedName, String? fullAddressText}) {
    AddressDialog(
      type: AddressType.province,
      selectedProvinceName: selectedName,
      fullAddressText: fullAddressText,
    )
      ..initialize(context: context)
      ..delegate = this
      ..show();
  }

  void _onDistrictSelectFieldPressed(BuildContext context, {String? selectedName, String? fullAddressText}) {
    final state = _bloc.state;
    final provinceName = _provinceSelected?.name ?? _provinceNameStr ?? state.defaultAddress?.province;
    if (provinceName == null || provinceName.isEmpty) {
      ToastUtils.show(context, message: context.pleaseSelectProvinceOrCity);
      return;
    }
    AddressDialog(
      type: AddressType.district,
      provinceName: provinceName,
      selectedDistrictName: selectedName,
      fullAddressText: fullAddressText,
    )
      ..initialize(context: context)
      ..delegate = this
      ..show();
  }

  void _onWardSelectFieldPressed(BuildContext context, {String? selectedName, String? fullAddressText}) {
    final state = _bloc.state;
    final provinceName = _provinceSelected?.name ?? _provinceNameStr ?? state.defaultAddress?.province;
    if (provinceName == null || provinceName.isEmpty) {
      ToastUtils.show(context, message: context.pleaseSelectProvinceOrCity);
      return;
    }
    final districtName = _districtSelected?.name ?? _districtNameStr ?? state.defaultAddress?.district;
    if (districtName == null || districtName.isEmpty) {
      ToastUtils.show(context, message: context.pleaseSelectDistrictOrCounty);
      return;
    }
    AddressDialog(
      type: AddressType.ward,
      provinceName: provinceName,
      districtName: districtName,
      selectedWardName: selectedName,
      fullAddressText: fullAddressText,
    )
      ..initialize(context: context)
      ..delegate = this
      ..show();
  }

  @override
  void onProvinceConfirm(ProvinceModel? province) {
    _provinceSelected = province;
    _provinceNameStr = null;
    _districtSelected = null;
    _districtNameStr = null;
    _wardSelected = null;
    _wardNameStr = null;
    _refresh.value++;
  }

  @override
  void onDistrictConfirm(DistrictModel? district) {
    _districtSelected = district;
    _districtNameStr = null;
    _wardSelected = null;
    _wardNameStr = null;
    _refresh.value++;
  }

  @override
  void onWardConfirm(WardModel? ward) {
    _wardSelected = ward;
    _wardNameStr = null;
    _refresh.value++;
  }

  Future<void> _useCurrentLocation(BuildContext context) async {
    final loc = await _getLocationAddress.exec();
    if (loc == null) {
      ToastUtils.show(context, message: context.cannotGetCurrentLocation);
      return;
    }
    _provinceSelected = null;
    _districtSelected = null;
    _wardSelected = null;
    _provinceNameStr = loc.province;
    _districtNameStr = loc.district;
    _wardNameStr = loc.ward;
    final street = (loc.street ?? '').trim();
    if (street.isNotEmpty) _streetController.text = street;
    _refresh.value++;
  }
}
