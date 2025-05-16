part of 'address_edit_bloc.dart';

class AddressEditState extends BaseBlocState {
  final String? province;
  final String? district;
  final String? ward;
  final bool isDefault;

  final String? streetMessage;
  final String? fullNameMessage;
  final String? phoneMessage;

  final AddressEntity? entity;

  AddressEditState({
    super.errorMessage,
    super.isInitialLoading,
    super.isLoading,
    this.province,
    this.district,
    this.ward,
    this.fullNameMessage,
    this.phoneMessage,
    this.streetMessage,
    this.isDefault = false,
    this.entity,
  });

  bool get isRegisterEnabled {
    return !province.isNullOrEmpty &&
        fullNameMessage.isNullOrEmpty &&
        phoneMessage.isNullOrEmpty &&
        streetMessage.isNullOrEmpty &&
        !district.isNullOrEmpty &&
        !ward.isNullOrEmpty;
  }

  factory AddressEditState.initialize() {
    return AddressEditState(isInitialLoading: true);
  }

  AddressEditState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    String? province,
    String? district,
    String? ward,
    bool? isDefault,
    String? phoneMessage,
    String? fullNameMessage,
    String? streetMessage,
    AddressEntity? entity,
  }) {
    return AddressEditState(
      isLoading: isLoading ?? this.isLoading,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      province: province ?? this.province,
      district: district ?? this.district,
      ward: ward ?? this.ward,
      isDefault: isDefault ?? this.isDefault,
      fullNameMessage: fullNameMessage ?? this.fullNameMessage,
      phoneMessage: phoneMessage ?? this.phoneMessage,
      streetMessage: streetMessage ?? this.streetMessage,
      entity: entity ?? this.entity,
    );
  }
}
