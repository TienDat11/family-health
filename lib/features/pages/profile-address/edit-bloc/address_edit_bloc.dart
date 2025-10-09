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

part 'address_edit_event.dart';
part 'address_edit_state.dart';

class AddressEditBloc extends BaseBloc<AddressEditEvent, AddressEditState> {
  final UpdateAddressUseCase updateAddress;
  final FetchAddressByIdUseCase fetchAddressById;
  final ForwardGeocodeAddressUseCase forwardGeocode;

  AddressEditBloc({
    required this.updateAddress,
    required this.fetchAddressById,
    required this.forwardGeocode,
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

  String _composeAddress({
    required String province,
    required String district,
    required String ward,
    required String street,
  }) {
    return [province, district, ward, street].where((e) => e.trim().isNotEmpty).join(', ');
  }

  bool _isValidCoord(double? lat, double? lon) {
    if (lat == null || lon == null) return false;
    if (lat == 0 || lon == 0) return false;
    return lat >= -90 && lat <= 90 && lon >= -180 && lon <= 180;
  }

  FutureOr<void> _onAddressUpdate(
      EditAddressEvent event,
      Emitter<AddressEditState> emit,
      ) async {
    LogUtils.methodIn();

    final String fullName = event.fullName;
    final String phoneNumber = event.phoneNumber;
    final String province = event.province;
    final String district = event.district;
    final String ward = event.ward;
    final String street = event.street;
    final bool isDefault = event.isDefault;

    if (phoneNumber.isValidPhoneNumber) {
      try {
        emit(state.copyWith(isLoading: true));

        final fullAddress = _composeAddress(
          province: province,
          district: district,
          ward: ward,
          street: street,
        );
        final AddressEntity? entity = state.entity;
        double? lat = entity?.latitude;
        double? lon = entity?.longitude;
        final bool hasValidCoordinates = _isValidCoord(lat, lon);
        final bool locationChanged = entity == null ||
            (entity.street ?? entity.address ?? '').trim() != street.trim() ||
            (entity.ward ?? '').trim() != ward.trim() ||
            (entity.district ?? '').trim() != district.trim() ||
            (entity.province ?? '').trim() != province.trim();

        if (!hasValidCoordinates || locationChanged) {
          GeoPointEntity? geo;
          try {
            if (fullAddress.trim().isNotEmpty) {
              geo = await forwardGeocode.exec(fullAddress);
            }
          } catch (e) {
            LogUtils.e('[AddressEditBloc] geocode failed: $e');
          }
          if (_isValidCoord(geo?.latitude, geo?.longitude)) {
            lat = geo!.latitude;
            lon = geo.longitude;
          } else if (locationChanged) {
            lat = null;
            lon = null;
          }
        }

        final double latValue = lat ?? 0;
        final double lonValue = lon ?? 0;

        updateAddress.setParams(UpdateAddressParams(
          id: state.entity!.id,
          fullName: fullName,
          phone: phoneNumber,
          province: province,
          district: district,
          ward: ward,
          address: street,
          isDefaultAddress: isDefault,
          latitude: latValue,
          longitude: lonValue,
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
