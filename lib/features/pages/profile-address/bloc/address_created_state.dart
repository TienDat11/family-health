part of 'address_created_bloc.dart';

class AddressCreatedState extends BaseBlocState {
  final String? province;
  final String? district;
  final String? ward;
  final bool isDefault;

  final String? streetMessage;
  final String? fullNameMessage;
  final String? phoneMessage;

  AddressCreatedState({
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
  });

  bool get isRegisterEnabled {
    return !province.isNullOrEmpty &&
        fullNameMessage.isNullOrEmpty &&
        phoneMessage.isNullOrEmpty &&
        streetMessage.isNullOrEmpty &&
        !district.isNullOrEmpty &&
        !ward.isNullOrEmpty;
  }

  factory AddressCreatedState.initialize() {
    return AddressCreatedState();
  }

  AddressCreatedState copyWith({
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
  }) {
    return AddressCreatedState(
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
    );
  }
}
