part of 'dialogs.dart';

class ChangeCurrentAddressDialog extends BaseDialog
    implements AddressDialogDelegate {
  late home.HomeBloc _bloc;
  late AddressCreatedBloc _addressCreatedBloc;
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
    _addressCreatedBloc = featureLocator.get<AddressCreatedBloc>();
    _streetController = TextEditingController()
      ..addListener(() {
        _refresh.value++;
      });
    _getLocationAddress = featureLocator.get<GetLocationAddressUseCase>();
  }

  bool _neq(String? a, String? b) => (a ?? '').trim() != (b ?? '').trim();
  String _nz(String? s) => (s ?? '').trim();
  bool _blank(String? s) => _nz(s).isEmpty;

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

            // Base (giá trị cũ ban đầu)
            final baseProvince = state.currentProvince ?? d?.province;
            final baseDistrict = state.currentDistrict ?? d?.district;
            final baseWard = state.currentWard ?? d?.ward;
            final baseStreet = state.currentStreet ?? d?.street ?? '';

            // UI display values + cascade clearing
            final provinceName =
                _provinceSelected?.name ?? _provinceNameStr ?? baseProvince;

            final provinceChanged = _provinceSelected != null ||
                (_provinceNameStr != null &&
                    _neq(_provinceNameStr, baseProvince));

            final districtName = provinceChanged
                ? (_districtSelected?.name ?? _districtNameStr)
                : (_districtSelected?.name ?? _districtNameStr ?? baseDistrict);

            final districtChanged = provinceChanged ||
                _districtSelected != null ||
                (_districtNameStr != null &&
                    _neq(_districtNameStr, baseDistrict));

            final wardName = districtChanged
                ? (_wardSelected?.name ?? _wardNameStr)
                : (_wardSelected?.name ?? _wardNameStr ?? baseWard);

            // Đồng bộ street ban đầu 1 lần
            final streetFromState = state.currentStreet ?? d?.street ?? '';
            if (_streetController.text.isEmpty) {
              _streetController.text = streetFromState;
            }

            _lat ??= state.currentLat;
            _lon ??= state.currentLon;

            // ---- Submit-candidate (giá trị "sẽ gửi") giống _onConfirm ----
            final candProvince = _nz(
                _provinceSelected?.name ?? _provinceNameStr ?? baseProvince);
            final candDistrict = _nz(
              provinceChanged
                  ? (_districtSelected?.name ?? _districtNameStr ?? '')
                  : (_districtSelected?.name ??
                  _districtNameStr ??
                  baseDistrict ??
                  ''),
            );
            final candWard = _nz(
              districtChanged
                  ? (_wardSelected?.name ?? _wardNameStr ?? '')
                  : (_wardSelected?.name ?? _wardNameStr ?? baseWard ?? ''),
            );
            final candStreet = _nz(
              _streetController.text.isNotEmpty
                  ? _streetController.text
                  : streetFromState,
            );

            // 1) Đủ 4 field
            final isFilled = candProvince.isNotEmpty &&
                candDistrict.isNotEmpty &&
                candWard.isNotEmpty &&
                candStreet.isNotEmpty;

            // 2) Có thay đổi ít nhất 1 field
            final equalsAllOld = candProvince == _nz(baseProvince) &&
                candDistrict == _nz(baseDistrict) &&
                candWard == _nz(baseWard) &&
                candStreet == _nz(baseStreet);

            final isSubmitEnabled = isFilled && !equalsAllOld;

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
                                fontWeight: FontWeight.w400,
                              ),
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
                                fontWeight: FontWeight.w400,
                              ),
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
                                fontWeight: FontWeight.w400,
                              ),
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
                          titleSize: UISizes.font.sp14,
                        ),
                      ],
                    ),
                    SizedBox(height: UISizes.square.r28),
                    UIFullFillButton(
                      onPressed:
                      isSubmitEnabled ? () => _onConfirm(context) : null,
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
    final s = _bloc.state;
    final baseProvince = s.currentProvince ?? s.defaultAddress?.province;
    final effectiveProvinceChanged = _provinceSelected != null ||
        (_provinceNameStr != null && _neq(_provinceNameStr, baseProvince));
    final provinceName = effectiveProvinceChanged
        ? (_provinceSelected?.name ?? _provinceNameStr)
        : baseProvince;
    if (provinceName == null || provinceName.isEmpty) {
      ToastUtils.show(context, message: context.pleaseSelectProvinceOrCity);
      return;
    }
    AddressDialog(
      type: AddressType.district,
      provinceName: provinceName,
      selectedDistrictName: effectiveProvinceChanged ? null : selectedName,
      fullAddressText: fullAddressText,
    )
      ..initialize(context: context)
      ..delegate = this
      ..show();
  }

  void _onWardSelectFieldPressed(BuildContext context,
      {String? selectedName, String? fullAddressText}) {
    final s = _bloc.state;
    final baseProvince = s.currentProvince ?? s.defaultAddress?.province;
    final baseDistrict = s.currentDistrict ?? s.defaultAddress?.district;
    final effectiveProvinceChanged = _provinceSelected != null ||
        (_provinceNameStr != null && _neq(_provinceNameStr, baseProvince));
    final provinceName = effectiveProvinceChanged
        ? (_provinceSelected?.name ?? _provinceNameStr)
        : baseProvince;
    if (provinceName == null || provinceName.isEmpty) {
      ToastUtils.show(context, message: context.pleaseSelectProvinceOrCity);
      return;
    }
    final effectiveDistrictChanged = effectiveProvinceChanged ||
        _districtSelected != null ||
        (_districtNameStr != null && _neq(_districtNameStr, baseDistrict));
    final districtName = effectiveDistrictChanged
        ? (_districtSelected?.name ?? _districtNameStr)
        : baseDistrict;
    if (districtName == null || districtName.isEmpty) {
      ToastUtils.show(context, message: context.pleaseSelectDistrictOrCounty);
      return;
    }
    AddressDialog(
      type: AddressType.ward,
      provinceName: provinceName,
      districtName: districtName,
      selectedWardName: effectiveDistrictChanged ? null : selectedName,
    )
      ..initialize(context: context)
      ..delegate = this
      ..show();
  }

  @override
  void onProvinceConfirm(ProvinceModel? province) {
    _provinceSelected = province;
    // Clear District & Ward khi đổi Province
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
    // Clear Ward khi đổi District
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
    final s = _bloc.state;
    final d = s.defaultAddress;

    final baseProvince = s.currentProvince ?? d?.province;
    final baseDistrict = s.currentDistrict ?? d?.district;
    final baseWard = s.currentWard ?? d?.ward;

    final provinceChanged = _provinceSelected != null ||
        (_provinceNameStr != null && _neq(_provinceNameStr, baseProvince));
    final province =
        (_provinceSelected?.name ?? _provinceNameStr ?? baseProvince) ?? '';

    final district = provinceChanged
        ? (_districtSelected?.name ?? _districtNameStr ?? '')
        : (_districtSelected?.name ?? _districtNameStr ?? baseDistrict ?? '');

    final districtChanged = provinceChanged ||
        _districtSelected != null ||
        (_districtNameStr != null && _neq(_districtNameStr, baseDistrict));

    final ward = districtChanged
        ? (_wardSelected?.name ?? _wardNameStr ?? '')
        : (_wardSelected?.name ?? _wardNameStr ?? baseWard ?? '');

    final streetText = _streetController.text.trim();
    final street = streetText.isNotEmpty
        ? streetText
        : (s.currentStreet ?? d?.street ?? '').trim();

    final lat = _lat ?? s.currentLat;
    final lon = _lon ?? s.currentLon;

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
        lat: lat,
        lon: lon,
      ),
    );

    if (_setAsDefault) {
      final fullName = d?.name ?? '';
      final phoneNumber = d?.phone ?? '';
      _addressCreatedBloc.add(
        RegisterAddressEvent(
          fullName: fullName,
          phoneNumber: phoneNumber,
          province: province,
          district: district,
          ward: ward,
          street: street,
          isDefault: true,
          onCreateSuccess: () {
            LogUtils.d("RegisterAddressEvent: success");
          },
          onCreateFailure: () {
            LogUtils.d("RegisterAddressEvent: failure");
          },
        ),
      );
    }

    context.router.popForced();
  }
}
