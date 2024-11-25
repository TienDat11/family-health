part of 'address_created_bloc.dart';

sealed class AddressCreatedEvent extends BaseEvent {}

class InitialAddressCreatedEvent extends AddressCreatedEvent {}

class ChangeNameEvent extends AddressCreatedEvent {
  final String value;
  ChangeNameEvent({required this.value});
}

class ChangePhoneEvent extends AddressCreatedEvent {
  final String value;
  ChangePhoneEvent({required this.value});
}

class SelectProvinceEvent extends AddressCreatedEvent {
  final String value;
  SelectProvinceEvent({required this.value});
}

class SelectDistrictEvent extends AddressCreatedEvent {
  final String value;
  SelectDistrictEvent({required this.value});
}

class SelectWardEvent extends AddressCreatedEvent {
  final String value;
  SelectWardEvent({required this.value});
}

class SelectDefaultAddressEvent extends AddressCreatedEvent {
  final bool isDefault;
  SelectDefaultAddressEvent({required this.isDefault});
}

class ValidateChanged extends AddressCreatedEvent {
  final String? fullNameMessage;
  final String? phoneMessage;
  final String? streetMessage;

  ValidateChanged({
    this.fullNameMessage,
    this.phoneMessage,
    this.streetMessage,
  });
}

class RegisterAddressEvent extends AddressCreatedEvent {
  final String fullName;
  final String phoneNumber;
  final String province;
  final String district;
  final String ward;
  final String street;
  final bool isDefault;
  final VoidCallback? onCreateSuccess;
  final VoidCallback? onCreateFailure;

  RegisterAddressEvent({
    required this.fullName,
    required this.phoneNumber,
    required this.province,
    required this.district,
    required this.ward,
    required this.street,
    required this.isDefault,
    this.onCreateSuccess,
    this.onCreateFailure,
  });
}
