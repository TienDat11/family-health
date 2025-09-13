part of 'dialogs.dart';

enum AddressType { province, district, ward }

mixin AddressDialogDelegate {
  void onProvinceConfirm(ProvinceModel? province);
  void onDistrictConfirm(DistrictModel? district);
  void onWardConfirm(WardModel? ward);
}

class AddressDialog extends BaseDialog {
  late AddressBloc _bloc;
  final AddressType type;
  final String? provinceName;
  final String? districtName;
  final String? selectedProvinceName;
  final String? selectedDistrictName;
  final String? selectedWardName;
  final String? fullAddressText;
  bool _autoProvinceDone = false;
  bool _autoDistrictDone = false;
  bool _autoWardDone = false;
  AddressDialogDelegate? delegate;

  AddressDialog({
    required this.type,
    this.provinceName,
    this.districtName,
    this.selectedProvinceName,
    this.selectedDistrictName,
    this.selectedWardName,
    this.fullAddressText,
  }) {
    _bloc = featureLocator.get<AddressBloc>();
    if (type == AddressType.province) {
      _bloc.add(InitialAddressEvent.province());
    } else if (type == AddressType.district) {
      _bloc.add(InitialAddressEvent.district(provinceName: provinceName));
    } else if (type == AddressType.ward) {
      _bloc.add(InitialAddressEvent.ward(
        provinceName: provinceName,
        districtName: districtName,
      ));
    }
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
    return AppBlocBuilder(
      bloc: _bloc,
      builder: (context, isLoading) {
        return Expanded(
          child: Column(
            children: [
              Container(
                decoration: BoxDecoration(color: UIColors.gray200),
                padding: EdgeInsets.all(UISizes.square.r16),
                child: UISearchTextField(
                  onChanged: (newVal) {
                    if (type == AddressType.province) {
                      _bloc.add(AddressSearchProvince(text: newVal));
                    } else if (type == AddressType.district) {
                      _bloc.add(AddressSearchDistrict(text: newVal));
                    } else if (type == AddressType.ward) {
                      _bloc.add(AddressSearchWard(text: newVal));
                    }
                  },
                ),
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
                  child: BlocSelector<AddressBloc, AddressState, bool>(
                    selector: (state) => state.isInitialLoading,
                    builder: (ctx, isInitialLoading) {
                      if (isInitialLoading) {
                        return ListView.separated(
                          padding: EdgeInsets.zero,
                          itemBuilder: (_, __) => LoadingSkeleton(
                              height: UISizes.height.h22,
                              width: double.maxFinite),
                          separatorBuilder: (_, __) =>
                              SizedBox(height: UISizes.height.h16),
                          itemCount: 30,
                        );
                      }

                      if (type == AddressType.province) {
                        final provinces =
                            ctx.select<AddressBloc, List<ProvinceModel>>(
                                (b) => b.state.searchProvinces);
                        final selected =
                            ctx.select<AddressBloc, ProvinceModel?>(
                                (b) => b.state.provinceSelected);
                        if (!_autoProvinceDone &&
                            selected == null &&
                            provinces.isNotEmpty) {
                          final byDisplay = selectedProvinceName;
                          final byFull = _extractFromFullAddress(
                              fullAddressText, AddressType.province);
                          final target = byDisplay?.trim().isNotEmpty == true
                              ? byDisplay!
                              : (byFull ?? '');
                          if (target.isNotEmpty) {
                            final best = _pickBest<ProvinceModel>(
                                provinces, (p) => p.name, target);
                            if (best != null) {
                              _autoProvinceDone = true;
                              _bloc.add(
                                  ChangeAddressEvent.province(province: best));
                            }
                          }
                        }
                        return ListView.separated(
                          padding: EdgeInsets.symmetric(
                              vertical: UISizes.height.h16),
                          itemBuilder: (_, idx) {
                            final entity = provinces[idx];
                            return Container(
                              padding: EdgeInsets.symmetric(
                                  vertical: UISizes.height.h16,
                                  horizontal: UISizes.width.w8),
                              color: UIColors.white,
                              child: Row(
                                children: [
                                  UICheckboxButton(
                                    isSelected: entity.id == selected?.id,
                                    onChanged: (newVal) {
                                      if (!newVal) {
                                        _bloc.add(ClearAddressEvent.province());
                                      } else {
                                        _bloc.add(ChangeAddressEvent.province(
                                            province: entity));
                                      }
                                    },
                                  ),
                                  SizedBox(width: UISizes.width.w8),
                                  UIText(title: entity.name),
                                ],
                              ),
                            );
                          },
                          separatorBuilder: (_, __) =>
                              SizedBox(height: UISizes.height.h16),
                          itemCount: provinces.length,
                        );
                      }

                      if (type == AddressType.district) {
                        final districts =
                            ctx.select<AddressBloc, List<DistrictModel>>(
                                (b) => b.state.searchDistricts);
                        final selected =
                            ctx.select<AddressBloc, DistrictModel?>(
                                (b) => b.state.districtSelected);
                        if (!_autoDistrictDone &&
                            selected == null &&
                            districts.isNotEmpty) {
                          final byDisplay = selectedDistrictName;
                          final byFull = _extractFromFullAddress(
                              fullAddressText, AddressType.district);
                          final target = byDisplay?.trim().isNotEmpty == true
                              ? byDisplay!
                              : (byFull ?? '');
                          if (target.isNotEmpty) {
                            final best = _pickBest<DistrictModel>(
                                districts, (d) => d.name, target);
                            if (best != null) {
                              _autoDistrictDone = true;
                              _bloc.add(
                                  ChangeAddressEvent.district(district: best));
                            }
                          }
                        }
                        return ListView.separated(
                          padding: EdgeInsets.symmetric(
                              vertical: UISizes.height.h16),
                          itemBuilder: (_, idx) {
                            final entity = districts[idx];
                            return Container(
                              padding: EdgeInsets.symmetric(
                                  vertical: UISizes.height.h16,
                                  horizontal: UISizes.width.w8),
                              color: UIColors.white,
                              child: Row(
                                children: [
                                  UICheckboxButton(
                                    isSelected: entity.code == selected?.code,
                                    onChanged: (newVal) {
                                      if (!newVal) {
                                        _bloc.add(ClearAddressEvent.district());
                                      } else {
                                        _bloc.add(ChangeAddressEvent.district(
                                            district: entity));
                                      }
                                    },
                                  ),
                                  SizedBox(width: UISizes.width.w8),
                                  UIText(title: entity.name),
                                ],
                              ),
                            );
                          },
                          separatorBuilder: (_, __) =>
                              SizedBox(height: UISizes.height.h16),
                          itemCount: districts.length,
                        );
                      }

                      if (type == AddressType.ward) {
                        final wards = ctx.select<AddressBloc, List<WardModel>>(
                            (b) => b.state.searchWards);
                        final selected = ctx.select<AddressBloc, WardModel?>(
                            (b) => b.state.wardSelected);
                        if (!_autoWardDone &&
                            selected == null &&
                            wards.isNotEmpty) {
                          final byDisplay = selectedWardName;
                          final byFull = _extractFromFullAddress(
                              fullAddressText, AddressType.ward);
                          final target = byDisplay?.trim().isNotEmpty == true
                              ? byDisplay!
                              : (byFull ?? '');
                          if (target.isNotEmpty) {
                            final best = _pickBest<WardModel>(
                                wards, (w) => w.name, target);
                            if (best != null) {
                              _autoWardDone = true;
                              _bloc.add(ChangeAddressEvent.ward(ward: best));
                            }
                          }
                        }
                        return ListView.separated(
                          padding: EdgeInsets.symmetric(
                              vertical: UISizes.height.h16),
                          itemBuilder: (_, idx) {
                            final entity = wards[idx];
                            return Container(
                              padding: EdgeInsets.symmetric(
                                  vertical: UISizes.height.h16,
                                  horizontal: UISizes.width.w8),
                              color: UIColors.white,
                              child: Row(
                                children: [
                                  UICheckboxButton(
                                    isSelected: entity.code == selected?.code,
                                    onChanged: (newVal) {
                                      if (!newVal) {
                                        _bloc.add(ClearAddressEvent.ward());
                                      } else {
                                        _bloc.add(ChangeAddressEvent.ward(
                                            ward: entity));
                                      }
                                    },
                                  ),
                                  SizedBox(width: UISizes.width.w8),
                                  UIText(title: entity.name),
                                ],
                              ),
                            );
                          },
                          separatorBuilder: (_, __) =>
                              SizedBox(height: UISizes.height.h16),
                          itemCount: wards.length,
                        );
                      }

                      return const SizedBox.shrink();
                    },
                  ),
                ),
              ),
              SizedBox(height: UISizes.height.h28),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
                child: UIFullFillButton(
                  onPressed: () {
                    if (type == AddressType.province) {
                      delegate?.onProvinceConfirm(_bloc.state.provinceSelected);
                    } else if (type == AddressType.district) {
                      delegate?.onDistrictConfirm(_bloc.state.districtSelected);
                    } else if (type == AddressType.ward) {
                      delegate?.onWardConfirm(_bloc.state.wardSelected);
                    }
                    context.router.popForced();
                  },
                  isFullWidth: true,
                  backgroundColor: UIColors.primary,
                  child: UIText(
                      title: context.confirm,
                      titleColor: UIColors.white,
                      fontWeight: FontWeight.w500),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  String? _extractFromFullAddress(String? full, AddressType t) {
    if (full == null || full.trim().isEmpty) return null;
    final parts = full.split(',').map((e) => e.trim()).toList();
    if (parts.length < 3) return null;
    switch (t) {
      case AddressType.province:
        return parts.last;
      case AddressType.district:
        return parts[parts.length - 2];
      case AddressType.ward:
        return parts[parts.length - 3];
    }
  }

  T? _pickBest<T>(List<T> items, String Function(T) getName, String target) {
    final normTarget = _norm(getNameLike(target));
    double bestScore = 0;
    T? best;
    for (final it in items) {
      final s = _score(_norm(getName(it)), normTarget);
      if (s > bestScore) {
        bestScore = s;
        best = it;
      }
    }
    return (bestScore >= 0.4) ? best : null;
  }

  String _norm(String s) {
    s = _removeDiacritics(s).toLowerCase().trim();
    for (final p in const [
      'tinh ',
      'thanh pho ',
      'tp. ',
      'tp ',
      'quan ',
      'huyen ',
      'thi xa ',
      'thi tran ',
      'phuong ',
      'xa '
    ]) {
      if (s.startsWith(p)) {
        s = s.substring(p.length).trim();
        break;
      }
    }
    return s;
  }

  String getNameLike(String s) => s.replaceAll(RegExp(r'\s+'), ' ').trim();

  double _score(String a, String b) {
    if (a == b) return 1.0;
    final at = _tokens(a);
    final bt = _tokens(b);
    if (at.isEmpty || bt.isEmpty) return 0.0;
    final inter = at.intersection(bt).length.toDouble();
    final uni = at.union(bt).length.toDouble();
    var sc = inter / uni;
    if (a.contains(b) || b.contains(a)) sc = (sc + 1.0) / 2.0;
    return sc;
  }

  Set<String> _tokens(String s) {
    final raw = s.split(RegExp(r'[^0-9a-zA-Z]+')).where((e) => e.isNotEmpty);
    return raw.map((e) => e).toSet();
  }

  String _removeDiacritics(String str) {
    const src =
        'àáạảãâầấậẩẫăằắặẳẵèéẹẻẽêềếệểễìíịỉĩòóọỏõôồốộổỗơờớợởỡùúụủũưừứựửữỳýỵỷỹđ'
        'ÀÁẠẢÃÂẦẤẬẨẪĂẰẮẶẲẴÈÉẸẺẼÊỀẾỆỂỄÌÍỊỈĨÒÓỌỎÕÔỒỐỘỔỖƠỜỚỢỞỠÙÚỤỦŨƯỪỨỰỬỮỲÝỴỶỸĐ';
    const dst =
        'aaaaaaaaaaaaaaaaaeeeeeeeeeeeiiiiiooooooooooooooooouuuuuuuuuuuyyyyyd'
        'AAAAAAAAAAAAAAAAAEEEEEEEEEEEIIIIIoooooooooooooooooUUUUUUUUUUUYYYYYĐ';
    final map = <String, String>{};
    for (var i = 0; i < src.length; i++) {
      map[src[i]] = dst[i];
    }
    final sb = StringBuffer();
    for (final ch in str.split('')) {
      sb.write(map[ch] ?? ch);
    }
    return sb.toString();
  }
}

class AddressBloc extends BaseBloc<AddressEvent, AddressState> {
  final ProvinceRepository repository;

  AddressBloc({required this.repository}) : super(AddressState.initialize()) {
    on<InitialAddressEvent>(_onInitialAddress);
    on<ClearAddressEvent>(_onClearAddress);
    on<ChangeAddressEvent>(_onChangeAddress);
    on<AddressSearchWard>(_onSearchWard);
    on<AddressSearchDistrict>(_onSearchDistrict);
    on<AddressSearchProvince>(_onSearchProvince);
  }

  Future<void> _onSearchWard(
      AddressSearchWard event, Emitter<AddressState> emit) async {
    emit(state.copyWith(
      searchWards: state.wards.where((e) {
        return e.name.contains(event.text) || e.codename.contains(event.text);
      }).toList(),
    ));
  }

  Future<void> _onSearchDistrict(
      AddressSearchDistrict event, Emitter<AddressState> emit) async {
    emit(state.copyWith(
      searchDistricts: state.districts.where((e) {
        return e.name.contains(event.text) || e.codename.contains(event.text);
      }).toList(),
    ));
  }

  Future<void> _onSearchProvince(
      AddressSearchProvince event, Emitter<AddressState> emit) async {
    emit(state.copyWith(
      searchProvinces: state.provinces.where((e) {
        return e.name.contains(event.text) || e.codename.contains(event.text);
      }).toList(),
    ));
  }

  Future<void> _onInitialAddress(
      InitialAddressEvent event, Emitter<AddressState> emit) async {
    try {
      final response = await repository.getProvinces();
      emit(state.copyWith(
        provinces: response.items,
        searchProvinces: response.items,
        isInitialLoading: false,
      ));

      if (event.type == AddressType.district) {
        final idx =
            state.provinces.indexWhere((e) => e.name == event.provinceName);
        if (idx == -1) {
          emit(state.copyWith(
              districts: [], searchDistricts: [], isInitialLoading: false));
          return;
        }
        final results =
            await repository.getDistricts(provinceId: state.provinces[idx].id);
        emit(state.copyWith(
            districts: results,
            searchDistricts: results,
            isInitialLoading: false));
      } else if (event.type == AddressType.ward) {
        final idx =
            state.provinces.indexWhere((e) => e.name == event.provinceName);
        if (idx == -1) {
          emit(state.copyWith(
              districts: [], searchDistricts: [], isInitialLoading: false));
          return;
        }
        final results =
            await repository.getDistricts(provinceId: state.provinces[idx].id);
        emit(state.copyWith(
            districts: results,
            searchDistricts: results,
            isInitialLoading: false));
        final jdx =
            state.districts.indexWhere((e) => e.name == event.districtName);
        if (jdx == -1) {
          emit(state
              .copyWith(wards: [], searchWards: [], isInitialLoading: false));
          return;
        }
        final wards = await repository.getWards(
          provinceId: state.provinces[idx].id,
          districtCode: state.districts[jdx].code,
        );
        emit(state.copyWith(
            wards: wards, searchWards: wards, isInitialLoading: false));
      }
    } on Exception catch (e) {
      LogUtils.e(e.toString());
    }
  }

  Future<void> _onClearAddress(
      ClearAddressEvent event, Emitter<AddressState> emit) async {
    try {
      switch (event.type) {
        case AddressType.province:
          emit(state.clearProvince());
          return;
        case AddressType.district:
          emit(state.clearDistrict());
          return;
        case AddressType.ward:
          emit(state.clearWard());
          return;
      }
    } on Exception catch (e) {
      LogUtils.e(e.toString());
    }
  }

  Future<void> _onChangeAddress(
      ChangeAddressEvent event, Emitter<AddressState> emit) async {
    try {
      switch (event.type) {
        case AddressType.province:
          emit(state.copyWith(provinceSelected: event.province));
          return;
        case AddressType.district:
          emit(state.copyWith(districtSelected: event.district));
          return;
        case AddressType.ward:
          emit(state.copyWith(wardSelected: event.ward));
          return;
      }
    } on Exception catch (e) {
      LogUtils.e(e.toString());
    }
  }
}

class AddressEvent extends BaseEvent {}

class AddressSearchProvince extends AddressEvent {
  final String text;
  AddressSearchProvince({required this.text});
}

class AddressSearchDistrict extends AddressEvent {
  final String text;
  AddressSearchDistrict({required this.text});
}

class AddressSearchWard extends AddressEvent {
  final String text;
  AddressSearchWard({required this.text});
}

class ChangeAddressEvent extends AddressEvent {
  final AddressType type;
  final ProvinceModel? province;
  final DistrictModel? district;
  final WardModel? ward;
  ChangeAddressEvent.province({required this.province})
      : type = AddressType.province,
        district = null,
        ward = null;
  ChangeAddressEvent.district({required this.district})
      : type = AddressType.district,
        province = null,
        ward = null;
  ChangeAddressEvent.ward({required this.ward})
      : type = AddressType.ward,
        district = null,
        province = null;
}

class ClearAddressEvent extends AddressEvent {
  final AddressType type;
  ClearAddressEvent.province() : type = AddressType.province;
  ClearAddressEvent.district() : type = AddressType.district;
  ClearAddressEvent.ward() : type = AddressType.ward;
}

class InitialAddressEvent extends AddressEvent {
  final AddressType type;
  InitialAddressEvent.province()
      : type = AddressType.province,
        provinceName = null,
        districtName = null;
  final String? provinceName;
  InitialAddressEvent.district({required this.provinceName})
      : type = AddressType.district,
        districtName = null;
  final String? districtName;
  InitialAddressEvent.ward(
      {required this.provinceName, required this.districtName})
      : type = AddressType.ward;
}

class AddressState extends BaseBlocState {
  final List<ProvinceModel> provinces;
  final List<ProvinceModel> searchProvinces;
  final List<DistrictModel> districts;
  final List<DistrictModel> searchDistricts;
  final List<WardModel> searchWards;
  final List<WardModel> wards;
  final ProvinceModel? provinceSelected;
  final DistrictModel? districtSelected;
  final WardModel? wardSelected;

  AddressState({
    super.errorMessage,
    super.isInitialLoading,
    super.isLoading,
    this.provinces = const [],
    this.searchProvinces = const [],
    this.districts = const [],
    this.searchDistricts = const [],
    this.wards = const [],
    this.searchWards = const [],
    this.provinceSelected,
    this.districtSelected,
    this.wardSelected,
  });

  factory AddressState.initialize() {
    return AddressState(isInitialLoading: true);
  }

  AddressState clearProvince() {
    return AddressState(
      isLoading: isLoading,
      isInitialLoading: isInitialLoading,
      errorMessage: errorMessage,
      provinces: provinces,
      searchProvinces: searchProvinces,
      districts: districts,
      searchDistricts: searchDistricts,
      wards: wards,
      searchWards: searchWards,
      provinceSelected: null,
      districtSelected: districtSelected,
      wardSelected: wardSelected,
    );
  }

  AddressState clearDistrict() {
    return AddressState(
      isLoading: isLoading,
      isInitialLoading: isInitialLoading,
      errorMessage: errorMessage,
      provinces: provinces,
      searchProvinces: searchProvinces,
      districts: districts,
      searchDistricts: searchDistricts,
      wards: wards,
      searchWards: searchWards,
      provinceSelected: provinceSelected,
      districtSelected: null,
      wardSelected: wardSelected,
    );
  }

  AddressState clearWard() {
    return AddressState(
      isLoading: isLoading,
      isInitialLoading: isInitialLoading,
      errorMessage: errorMessage,
      provinces: provinces,
      searchProvinces: searchProvinces,
      districts: districts,
      searchDistricts: searchDistricts,
      wards: wards,
      searchWards: searchWards,
      provinceSelected: provinceSelected,
      districtSelected: districtSelected,
      wardSelected: null,
    );
  }

  AddressState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    List<ProvinceModel>? provinces,
    List<DistrictModel>? districts,
    List<WardModel>? wards,
    List<ProvinceModel>? searchProvinces,
    List<DistrictModel>? searchDistricts,
    List<WardModel>? searchWards,
    ProvinceModel? provinceSelected,
    DistrictModel? districtSelected,
    WardModel? wardSelected,
  }) {
    return AddressState(
      isLoading: isLoading ?? this.isLoading,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      provinces: provinces ?? this.provinces,
      searchProvinces: searchProvinces ?? this.searchProvinces,
      districts: districts ?? this.districts,
      searchDistricts: searchDistricts ?? this.searchDistricts,
      wards: wards ?? this.wards,
      searchWards: searchWards ?? this.searchWards,
      provinceSelected: provinceSelected ?? this.provinceSelected,
      districtSelected: districtSelected ?? this.districtSelected,
      wardSelected: wardSelected ?? this.wardSelected,
    );
  }
}
