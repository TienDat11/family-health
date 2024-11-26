import 'dart:async';
import 'dart:ui';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/requests/address_params.dart';
import 'package:glasses/domain/usecases/address_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:glasses/shared/utils/string_utils.dart';

part 'address_created_event.dart';
part 'address_created_state.dart';

class AddressCreatedBloc
    extends BaseBloc<AddressCreatedEvent, AddressCreatedState> {
  final CreateAddressUseCase createAddress;

  AddressCreatedBloc({
    required this.createAddress,
  }) : super(AddressCreatedState.initialize()) {
    on<SelectProvinceEvent>(_onSelectProvince);
    on<SelectDistrictEvent>(_onSelectDistrict);
    on<SelectWardEvent>(_onSelectWard);
    on<SelectDefaultAddressEvent>(_onSelectDefaultAddress);
    on<ValidateChanged>(_onValidateChanged);
    on<RegisterAddressEvent>(_onAddressRegister);
  }

  FutureOr<void> _onSelectDefaultAddress(
    SelectDefaultAddressEvent event,
    Emitter<AddressCreatedState> emit,
  ) {
    emit(state.copyWith(isDefault: event.isDefault));
  }

  FutureOr<void> _onSelectProvince(
    SelectProvinceEvent event,
    Emitter<AddressCreatedState> emit,
  ) {
    emit(state.copyWith(province: event.value));
  }

  FutureOr<void> _onSelectDistrict(
    SelectDistrictEvent event,
    Emitter<AddressCreatedState> emit,
  ) {
    emit(state.copyWith(district: event.value));
  }

  FutureOr<void> _onSelectWard(
    SelectWardEvent event,
    Emitter<AddressCreatedState> emit,
  ) {
    emit(state.copyWith(ward: event.value));
  }

  FutureOr<void> _onValidateChanged(
    ValidateChanged event,
    Emitter<AddressCreatedState> emit,
  ) {
    emit(state.copyWith(
      phoneMessage: event.phoneMessage,
      fullNameMessage: event.fullNameMessage,
    ));
  }

  FutureOr<void> _onAddressRegister(
    RegisterAddressEvent event,
    Emitter<AddressCreatedState> emit,
  ) async {
    LogUtils.methodIn();
    String fullName = event.fullName;
    String phoneNumber = event.phoneNumber;
    String province = event.province;
    String district = event.district;
    String ward = event.ward;
    String street = event.street;
    bool isDefault = event.isDefault;
    if (phoneNumber.isValidPhoneNumber) {
      try {
        emit(state.copyWith(isLoading: true));
        createAddress.setParams(AddressParams(
          fullName: fullName,
          phone: phoneNumber,
          province: province,
          district: district,
          ward: ward,
          address: street,
          isDefaultAddress: isDefault,
        ));
        await createAddress.exec();
        event.onCreateSuccess?.call();
      } on Exception catch (e) {
        LogUtils.e(e.toString());
        event.onCreateFailure?.call();
      } finally {
        emit(state.copyWith(isLoading: false));
      }
    }
  }
}
