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

  AddressDialogDelegate? delegate;

  AddressDialog({
    required this.type,
    this.provinceName,
    this.districtName,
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
      builder: (context, isLoading) {
        return Expanded(
          child: Column(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: UIColors.gray200,
                ),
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
                  padding: EdgeInsets.symmetric(
                    horizontal: UISizes.square.r16,
                  ),
                  child: BlocSelector<AddressBloc, AddressState, bool>(
                    selector: (state) => state.isInitialLoading,
                    builder: (ctx, isInitialLoading) {
                      if (isInitialLoading) {
                        return ListView.separated(
                          padding: EdgeInsets.zero,
                          itemBuilder: (_, idx) {
                            return LoadingSkeleton(
                              height: UISizes.height.h22,
                              width: double.maxFinite,
                            );
                          },
                          separatorBuilder: (_, __) {
                            return SizedBox(height: UISizes.height.h16);
                          },
                          itemCount: 30,
                        );
                      }

                      if (type == AddressType.province) {
                        final provinces =
                            ctx.select<AddressBloc, List<ProvinceModel>>(
                          (b) => b.state.searchProvinces,
                        );
                        final selected =
                            ctx.select<AddressBloc, ProvinceModel?>(
                          (b) => b.state.provinceSelected,
                        );
                        return ListView.separated(
                          padding: EdgeInsets.symmetric(
                            vertical: UISizes.height.h16,
                          ),
                          itemBuilder: (_, idx) {
                            final entity = provinces.elementAt(idx);
                            return Container(
                              padding: EdgeInsets.symmetric(
                                vertical: UISizes.height.h16,
                                horizontal: UISizes.width.w8,
                              ),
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
                                          province: entity,
                                        ));
                                      }
                                    },
                                  ),
                                  SizedBox(width: UISizes.width.w8),
                                  UIText(
                                    title: entity.name,
                                  ),
                                ],
                              ),
                            );
                          },
                          separatorBuilder: (_, __) {
                            return SizedBox(height: UISizes.height.h16);
                          },
                          itemCount: provinces.length,
                        );
                      }

                      if (type == AddressType.district) {
                        final districts =
                            ctx.select<AddressBloc, List<DistrictModel>>(
                          (b) => b.state.searchDistricts,
                        );
                        final selected =
                            ctx.select<AddressBloc, DistrictModel?>(
                          (b) => b.state.districtSelected,
                        );
                        return ListView.separated(
                          padding: EdgeInsets.symmetric(
                            vertical: UISizes.height.h16,
                          ),
                          itemBuilder: (_, idx) {
                            final entity = districts.elementAt(idx);
                            return Container(
                              padding: EdgeInsets.symmetric(
                                vertical: UISizes.height.h16,
                                horizontal: UISizes.width.w8,
                              ),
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
                                          district: entity,
                                        ));
                                      }
                                    },
                                  ),
                                  SizedBox(width: UISizes.width.w8),
                                  UIText(
                                    title: entity.name,
                                  ),
                                ],
                              ),
                            );
                          },
                          separatorBuilder: (_, __) {
                            return SizedBox(height: UISizes.height.h16);
                          },
                          itemCount: districts.length,
                        );
                      }

                      if (type == AddressType.ward) {
                        final wards = ctx.select<AddressBloc, List<WardModel>>(
                          (b) => b.state.searchWards,
                        );
                        final selected = ctx.select<AddressBloc, WardModel?>(
                          (b) => b.state.wardSelected,
                        );
                        return ListView.separated(
                          padding: EdgeInsets.symmetric(
                            vertical: UISizes.height.h16,
                          ),
                          itemBuilder: (_, idx) {
                            final entity = wards.elementAt(idx);
                            return Container(
                              padding: EdgeInsets.symmetric(
                                vertical: UISizes.height.h16,
                                horizontal: UISizes.width.w8,
                              ),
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
                                          ward: entity,
                                        ));
                                      }
                                    },
                                  ),
                                  SizedBox(width: UISizes.width.w8),
                                  UIText(
                                    title: entity.name,
                                  ),
                                ],
                              ),
                            );
                          },
                          separatorBuilder: (_, __) {
                            return SizedBox(height: UISizes.height.h16);
                          },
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
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class AddressBloc extends BaseBloc<AddressEvent, AddressState> {
  final ProvinceRepository repository;

  AddressBloc({
    required this.repository,
  }) : super(AddressState.initialize()) {
    on<InitialAddressEvent>(_onInitialAddress);
    on<ClearAddressEvent>(_onClearAddress);
    on<ChangeAddressEvent>(_onChangeAddress);
    on<AddressSearchWard>(_onSearchWard);
    on<AddressSearchDistrict>(_onSearchDistrict);
    on<AddressSearchProvince>(_onSearchProvince);
  }

  Future<void> _onSearchWard(
    AddressSearchWard event,
    Emitter<AddressState> emit,
  ) async {
    emit(state.copyWith(
      searchWards: state.wards.where((e) {
        return e.name.contains(event.text) || e.codename.contains(event.text);
      }).toList(),
    ));
  }

  Future<void> _onSearchDistrict(
    AddressSearchDistrict event,
    Emitter<AddressState> emit,
  ) async {
    emit(state.copyWith(
      searchDistricts: state.districts.where((e) {
        return e.name.contains(event.text) || e.codename.contains(event.text);
      }).toList(),
    ));
  }

  Future<void> _onSearchProvince(
    AddressSearchProvince event,
    Emitter<AddressState> emit,
  ) async {
    emit(state.copyWith(
      searchProvinces: state.provinces.where((e) {
        return e.name.contains(event.text) || e.codename.contains(event.text);
      }).toList(),
    ));
  }

  Future<void> _onInitialAddress(
    InitialAddressEvent event,
    Emitter<AddressState> emit,
  ) async {
    LogUtils.methodIn(
      message:
          "event.provinceName: ${event.provinceName}, {${event.districtName}",
    );

    try {
      final response = await repository.getProvinces();
      emit(state.copyWith(
        provinces: response.items,
        searchProvinces: response.items,
        isInitialLoading: false,
      ));

      if (event.type == AddressType.district) {
        final idx = state.provinces.indexWhere((e) {
          return e.name == event.provinceName;
        });
        if (idx == -1) {
          emit(state.copyWith(
            districts: [],
            searchDistricts: [],
            isInitialLoading: false,
          ));
          return;
        }
        final results = await repository.getDistricts(
          provinceId: state.provinces[idx].id,
        );
        emit(state.copyWith(
          districts: results,
          searchDistricts: results,
          isInitialLoading: false,
        ));
      } else if (event.type == AddressType.ward) {
        final idx = state.provinces.indexWhere((e) {
          return e.name == event.provinceName;
        });
        if (idx == -1) {
          emit(state.copyWith(
            districts: [],
            searchDistricts: [],
            isInitialLoading: false,
          ));
          return;
        }
        final results = await repository.getDistricts(
          provinceId: state.provinces[idx].id,
        );
        emit(state.copyWith(
          districts: results,
          searchDistricts: results,
          isInitialLoading: false,
        ));
        final jdx = state.districts.indexWhere((e) {
          return e.name == event.districtName;
        });
        LogUtils.d("jdx: $jdx");
        if (jdx == -1) {
          emit(state.copyWith(
            wards: [],
            searchWards: [],
            isInitialLoading: false,
          ));
          return;
        }
        LogUtils.d("state.districts[jdx].code: ${state.districts[jdx].code}");
        final wards = await repository.getWards(
          provinceId: state.provinces[idx].id,
          districtCode: state.districts[jdx].code,
        );
        LogUtils.d("wards: ${wards.length}");
        emit(state.copyWith(
          wards: wards,
          searchWards: wards,
          isInitialLoading: false,
        ));
      }
    } on Exception catch (e) {
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
  }

  Future<void> _onClearAddress(
    ClearAddressEvent event,
    Emitter<AddressState> emit,
  ) async {
    LogUtils.methodIn();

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
    LogUtils.methodOut();
  }

  Future<void> _onChangeAddress(
    ChangeAddressEvent event,
    Emitter<AddressState> emit,
  ) async {
    LogUtils.methodIn();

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
    LogUtils.methodOut();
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

  InitialAddressEvent.district({
    required this.provinceName,
  })  : type = AddressType.district,
        districtName = null;

  final String? districtName;

  InitialAddressEvent.ward({
    required this.provinceName,
    required this.districtName,
  }) : type = AddressType.ward;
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
