import 'dart:async';
import 'dart:ui';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/requests/address_params.dart';
import 'package:glasses/domain/entities/address_entity.dart';
import 'package:glasses/domain/usecases/address_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:glasses/shared/utils/string_utils.dart';

part 'address_edit_event.dart';
part 'address_edit_state.dart';

class AddressEditBloc extends BaseBloc<AddressEditEvent, AddressEditState> {
  final UpdateAddressUseCase updateAddress;
  final FetchAddressByIdUseCase fetchAddressById;

  AddressEditBloc({
    required this.updateAddress,
    required this.fetchAddressById,
  }) : super(AddressEditState.initialize()) {
    on<InitialAddressEditEvent>(_onInitialAddressEdit);
    on<SelectProvinceEvent>(_onSelectProvince);
    on<SelectDistrictEvent>(_onSelectDistrict);
    on<SelectWardEvent>(_onSelectWard);
    on<SelectDefaultAddressEvent>(_onSelectDefaultAddress);
    on<ValidateChanged>(_onValidateChanged);
    on<EditAddressEvent>(_onAddressUpdate);
  }

  FutureOr<void> _onSelectDefaultAddress(
    SelectDefaultAddressEvent event,
    Emitter<AddressEditState> emit,
  ) {
    emit(state.copyWith(isDefault: event.isDefault));
  }

  FutureOr<void> _onSelectProvince(
    SelectProvinceEvent event,
    Emitter<AddressEditState> emit,
  ) {
    emit(state.copyWith(
      province: event.value,
      district: '',
      ward: '',
    ));
  }

  FutureOr<void> _onSelectDistrict(
    SelectDistrictEvent event,
    Emitter<AddressEditState> emit,
  ) {
    emit(state.copyWith(
      district: event.value,
      ward: '',
    ));
  }

  FutureOr<void> _onSelectWard(
    SelectWardEvent event,
    Emitter<AddressEditState> emit,
  ) {
    emit(state.copyWith(ward: event.value));
  }

  FutureOr<void> _onValidateChanged(
    ValidateChanged event,
    Emitter<AddressEditState> emit,
  ) {
    emit(state.copyWith(
      phoneMessage: event.phoneMessage,
      fullNameMessage: event.fullNameMessage,
    ));
  }

  FutureOr<void> _onAddressUpdate(
    EditAddressEvent event,
    Emitter<AddressEditState> emit,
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
        updateAddress.setParams(UpdateAddressParams(
          id: state.entity!.id,
          fullName: fullName,
          phone: phoneNumber,
          province: province,
          district: district,
          ward: ward,
          address: street,
          isDefaultAddress: isDefault,
        ));
        await updateAddress.exec();
        event.onCreateSuccess?.call();
      } on Exception catch (e) {
        LogUtils.e(e.toString());
        event.onCreateFailure?.call();
      } finally {
        emit(state.copyWith(isLoading: false));
      }
    }
  }

  FutureOr<void> _onInitialAddressEdit(
    InitialAddressEditEvent event,
    Emitter<AddressEditState> emit,
  ) async {
    try {
      emit(state.copyWith(isInitialLoading: true));
      fetchAddressById.setParams(event.id);
      final AddressEntity entity = await fetchAddressById.exec();
      emit(state.copyWith(
        entity: entity,
        province: entity.province,
        district: entity.district,
        ward: entity.ward,
        isDefault: entity.isDefault,
      ));
      event.onSuccess?.call(entity);
    } on Exception catch (e) {
      LogUtils.e(e.toString());
    } finally {
      emit(state.copyWith(isInitialLoading: false));
    }
  }
}
