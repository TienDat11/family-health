part of 'dialogs.dart';

class ChangeCurrentAddressDialog extends BaseDialog
    implements AddressDialogDelegate {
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
  double? _lat;
  double? _lon;
  bool _isLocating = false;

  ChangeCurrentAddressDialog() {
    _bloc = featureLocator.get<home.HomeBloc>();
    _streetController = TextEditingController();
    _getLocationAddress = featureLocator.get<GetLocationAddressUseCase>();
  }

  @override
  void onShow() {
    final s = _bloc.state;
    final d = s.defaultAddress;
    final province = s.currentProvince ?? d?.province;
    final district = s.currentDistrict ?? d?.district;
    final ward = s.currentWard ?? d?.ward;
    final street = s.currentStreet ?? d?.street;
    _provinceNameStr = province;
    _districtNameStr = district;
    _wardNameStr = ward;
    _streetController.text = street ?? '';
    _lat = s.currentLat;
    _lon = s.currentLon;
    _refresh.value++;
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
            Spacer(),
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

            final provinceName = _provinceSelected?.name ??
                _provinceNameStr ??
                state.currentProvince ??
                d?.province;

            final districtName = _districtSelected?.name ??
                _districtNameStr ??
                state.currentDistrict ??
                d?.district;

            final wardName = _wardSelected?.name ??
                _wardNameStr ??
                state.currentWard ??
                d?.ward;

            final streetFromState = state.currentStreet ?? d?.street ?? '';
            if (_streetController.text.isEmpty) {
              _streetController.text = streetFromState;
            }

            _lat ??= state.currentLat;
            _lon ??= state.currentLon;

            return FlexibleScrollView(
              child: Container(
                decoration: BoxDecoration(color: UIColors.white),
                margin: EdgeInsets.only(top: UISizes.height.h16),
                padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
                child: Column(
                  children: [
                    // GestureDetector(
                    //   onTap: _isLocating
                    //       ? null
                    //       : () => _useCurrentLocation(context),
                    //   child: Container(
                    //     width: double.infinity,
                    //     padding: EdgeInsets.all(UISizes.square.r12),
                    //     decoration: BoxDecoration(
                    //       color: UIColors.gray200,
                    //       borderRadius:
                    //           BorderRadius.circular(UISizes.square.r12),
                    //       border: Border.all(color: UIColors.enableBorder),
                    //     ),
                    //     child: Row(
                    //       children: [
                    //         SvgPicture.asset(UISvgs.mapSvg,
                    //             height: UISizes.height.h20),
                    //         SizedBox(width: UISizes.square.r8),
                    //         Expanded(
                    //           child: UIText(
                    //             title: context.useCurrentLocation,
                    //             titleColor: UIColors.text,
                    //             fontWeight: FontWeight.w500,
                    //           ),
                    //         ),
                    //         SizedBox(
                    //           width: UISizes.square.r20,
                    //           height: UISizes.square.r20,
                    //           child: _isLocating
                    //               ? Padding(
                    //                   padding:
                    //                       EdgeInsets.all(UISizes.square.r2),
                    //                   child: CircularProgressIndicator(
                    //                       strokeWidth: 2),
                    //                 )
                    //               : Icon(Icons.chevron_right,
                    //                   color: UIColors.text),
                    //         ),
                    //       ],
                    //     ),
                    //   ),
                    // ),
                    // SizedBox(height: UISizes.square.r16),
                    Row(
                      children: [
                        Flexible(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              UIText(
                                  title: context.provinceOrCity,
                                  titleColor: UIColors.title,
                                  fontWeight: FontWeight.w400),
                              SizedBox(height: UISizes.square.r8),
                              UISelectField(
                                value: provinceName,
                                onPressed: () => _onProvinceSelectFieldPressed(
                                  context,
                                  selectedName: provinceName,
                                  fullAddressText:
                                      state.currentAddressText ?? d?.address,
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
                              UIText(
                                  title: context.districtOrCounty,
                                  titleColor: UIColors.title,
                                  fontWeight: FontWeight.w400),
                              SizedBox(height: UISizes.square.r8),
                              UISelectField(
                                value: districtName,
                                onPressed: () => _onDistrictSelectFieldPressed(
                                  context,
                                  selectedName: districtName,
                                  fullAddressText:
                                      state.currentAddressText ?? d?.address,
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
                              UIText(
                                  title: context.wardOrCommune,
                                  titleColor: UIColors.title,
                                  fontWeight: FontWeight.w400),
                              SizedBox(height: UISizes.square.r8),
                              UISelectField(
                                value: wardName,
                                onPressed: () => _onWardSelectFieldPressed(
                                  context,
                                  selectedName: wardName,
                                  fullAddressText:
                                      state.currentAddressText ?? d?.address,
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
                              UIText(
                                  title: context.specificAddress,
                                  titleColor: UIColors.title,
                                  fontWeight: FontWeight.w400),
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
                          onChanged: (v) {
                            _setAsDefault = v;
                            _refresh.value++;
                          },
                          activeColor: UIColors.primary,
                          inactiveThumbColor: Colors.grey,
                        ),
                        SizedBox(width: UISizes.square.r8),
                        UIText(
                            title: context.setAsDefaultAddress,
                            titleColor: UIColors.title,
                            fontWeight: FontWeight.w400,
                            titleSize: UISizes.font.sp14),
                      ],
                    ),
                    SizedBox(height: UISizes.square.r28),
                    UIFullFillButton(
                      onPressed: () {
                        _onConfirm(context);
                      },
                      isFullWidth: true,
                      backgroundColor: UIColors.primary,
                      child: UIText(
                          title: context.confirm,
                          titleColor: UIColors.white,
                          fontWeight: FontWeight.w500),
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

  void _onProvinceSelectFieldPressed(BuildContext context,
      {String? selectedName, String? fullAddressText}) {
    AddressDialog(
      type: AddressType.province,
      selectedProvinceName: selectedName,
      fullAddressText: fullAddressText,
    )
      ..initialize(context: context)
      ..delegate = this
      ..show();
  }

  void _onDistrictSelectFieldPressed(BuildContext context,
      {String? selectedName, String? fullAddressText}) {
    final state = _bloc.state;
    final provinceName = _provinceSelected?.name ??
        _provinceNameStr ??
        state.currentProvince ??
        state.defaultAddress?.province;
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

  void _onWardSelectFieldPressed(BuildContext context,
      {String? selectedName, String? fullAddressText}) {
    final state = _bloc.state;
    final provinceName = _provinceSelected?.name ??
        _provinceNameStr ??
        state.currentProvince ??
        state.defaultAddress?.province;
    if (provinceName == null || provinceName.isEmpty) {
      ToastUtils.show(context, message: context.pleaseSelectProvinceOrCity);
      return;
    }
    final districtName = _districtSelected?.name ??
        _districtNameStr ??
        state.currentDistrict ??
        state.defaultAddress?.district;
    if (districtName == null || districtName.isEmpty) {
      ToastUtils.show(context, message: context.pleaseSelectDistrictOrCounty);
      return;
    }
    AddressDialog(
      type: AddressType.ward,
      provinceName: provinceName,
      districtName: districtName,
      selectedWardName: selectedName,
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
    _isLocating = true;
    _refresh.value++;
    try {
      final gate = await LocationServices().ensureReady();
      if (gate != LocationGateResult.granted) {
        ToastUtils.show(context, message: context.cannotGetCurrentLocation);
        return;
      }
      await _fillFromCurrentLocation();
    } finally {
      _isLocating = false;
      _refresh.value++;
    }
  }

  Future<void> _fillFromCurrentLocation() async {
    final loc = await _getLocationAddress.exec();
    final pos = LocationServices().lastPosition;
    _lat = pos?.latitude;
    _lon = pos?.longitude;

    String? province = loc?.province;
    String? district = loc?.district;
    String? ward = loc?.ward;
    String? street = loc?.street;

    if ((province == null || province.isEmpty) ||
        (district == null || district.isEmpty) ||
        (ward == null || ward.isEmpty) ||
        (street == null || street.isEmpty)) {
      try {
        if (pos != null) {
          final placemarks = await geocoding.placemarkFromCoordinates(
              pos.latitude, pos.longitude);
          if (placemarks.isNotEmpty) {
            final p = placemarks.first;
            province ??= p.administrativeArea?.trim();
            district ??= (p.subAdministrativeArea ?? p.locality)?.trim();
            ward ??= (p.subLocality ?? '').trim();
            final th = p.thoroughfare?.trim();
            final sth = p.subThoroughfare?.trim();
            final builtStreet = [
              if (sth != null && sth.isNotEmpty) sth,
              if (th != null && th.isNotEmpty) th
            ].join(' ').trim();
            if (builtStreet.isNotEmpty) street = builtStreet;
          }
        }
      } catch (_) {}
    }

    _provinceSelected = null;
    _districtSelected = null;
    _wardSelected = null;

    _provinceNameStr = province;
    _districtNameStr = district;
    _wardNameStr = ward;
    if (street != null && street.isNotEmpty) {
      _streetController.text = street;
    }

    _refresh.value++;
  }

  void _onConfirm(BuildContext context) {
    final province = (_provinceSelected?.name ??
            _provinceNameStr ??
            _bloc.state.currentProvince ??
            '')
        .trim();
    final district = (_districtSelected?.name ??
            _districtNameStr ??
            _bloc.state.currentDistrict ??
            '')
        .trim();
    final ward =
        (_wardSelected?.name ?? _wardNameStr ?? _bloc.state.currentWard ?? '')
            .trim();
    final street = _streetController.text.trim();

    final parts = <String>[];
    if (street.isNotEmpty) parts.add(street);
    if (ward.isNotEmpty) parts.add(ward);
    if (district.isNotEmpty) parts.add(district);
    if (province.isNotEmpty) parts.add(province);
    final fullAddressText = parts.join(', ');

    _bloc.add(
      home.UpdateCurrentAddressEvent(
        fullAddressText: fullAddressText,
        province: province.isEmpty ? null : province,
        district: district.isEmpty ? null : district,
        ward: ward.isEmpty ? null : ward,
        street: street.isEmpty ? null : street,
        setAsDefault: _setAsDefault,
        lat: _lat,
        lon: _lon,
      ),
    );
    context.router.popForced();
  }
}
