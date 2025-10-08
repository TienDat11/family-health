import 'dart:async';
import 'dart:ui';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/requests/address_params.dart';
import 'package:glasses/domain/entities/address_entity.dart';
import 'package:glasses/domain/entities/geo_point_entity.dart';
import 'package:glasses/domain/usecases/address_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:glasses/shared/utils/string_utils.dart';

part 'address_created_event.dart';
part 'address_created_state.dart';

class AddressCreatedBloc
    extends BaseBloc<AddressCreatedEvent, AddressCreatedState> {
  final CreateAddressUseCase createAddress;
  final GetDefaultAddressUseCase getDefaultAddress;
  final UpdateAddressUseCase updateAddress;
  final ForwardGeocodeAddressUseCase forwardGeocode;

  AddressCreatedBloc({
    required this.createAddress,
    required this.getDefaultAddress,
    required this.updateAddress,
    required this.forwardGeocode, // NEW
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
      streetMessage: event.streetMessage,
    ));
  }

  // Helper to compose full address: province, district, ward, address
  String _composeAddress({
    required String province,
    required String district,
    required String ward,
    required String street,
  }) {
    return [province, district, ward, street]
        .where((e) => e.trim().isNotEmpty)
        .join(', ');
  }

  FutureOr<void> _onAddressRegister(
    RegisterAddressEvent event,
    Emitter<AddressCreatedState> emit,
  ) async {
    if (!event.phoneNumber.isValidPhoneNumber) return;

    try {
      emit(state.copyWith(isLoading: true));

      // Compose full address and geocode
      final fullAddress = _composeAddress(
        province: event.province,
        district: event.district,
        ward: event.ward,
        street: event.street,
      );
      GeoPointEntity? geo;
      try {
        geo = await forwardGeocode.exec(fullAddress);
      } catch (e) {
        LogUtils.e('[AddressCreatedBloc] geocode failed: $e');
      }
      final double lat = geo?.latitude ?? 0;
      final double lon = geo?.longitude ?? 0;

      if (event.isDefault) {
        final AddressEntity? currentDefault = await getDefaultAddress.exec();
        if (currentDefault != null) {
          updateAddress.setParams(UpdateAddressParams(
            id: currentDefault.id,
            fullName: event.fullName,
            phone: event.phoneNumber,
            province: event.province,
            district: event.district,
            ward: event.ward,
            address: event.street,
            isDefaultAddress: true,
            latitude: lat, // NEW
            longitude: lon,
          ));
          await updateAddress.exec();
          event.onCreateSuccess?.call();
        } else {
          createAddress.setParams(AddressParams(
            fullName: event.fullName,
            phone: event.phoneNumber,
            province: event.province,
            district: event.district,
            ward: event.ward,
            address: event.street,
            isDefaultAddress: true,
            latitude: lat,
            longitude: lon,
          ));
          await createAddress.exec();
          event.onCreateSuccess?.call();
        }
      } else {
        createAddress.setParams(AddressParams(
          fullName: event.fullName,
          phone: event.phoneNumber,
          province: event.province,
          district: event.district,
          ward: event.ward,
          address: event.street,
          isDefaultAddress: false,
          latitude: lat, // NEW
          longitude: lon, // NEW
        ));
        await createAddress.exec();
        event.onCreateSuccess?.call();
      }
    } on Exception catch (e) {
      LogUtils.e(e.toString());
      event.onCreateFailure?.call();
    } finally {
      emit(state.copyWith(isLoading: false));
    }
  }
}
