part of 'address_edit_bloc.dart';

sealed class AddressEditEvent extends BaseEvent {}

class InitialAddressEditEvent extends AddressEditEvent {
  final String id;
  final Function(AddressEntity)? onSuccess;
  InitialAddressEditEvent({
    required this.id,
    this.onSuccess,
  });
}

class ChangeNameEvent extends AddressEditEvent {
  final String value;
  ChangeNameEvent({required this.value});
}

class ChangePhoneEvent extends AddressEditEvent {
  final String value;
  ChangePhoneEvent({required this.value});
}

class SelectProvinceEvent extends AddressEditEvent {
  final String value;
  SelectProvinceEvent({required this.value});
}

class SelectDistrictEvent extends AddressEditEvent {
  final String value;
  SelectDistrictEvent({required this.value});
}

class SelectWardEvent extends AddressEditEvent {
  final String value;
  SelectWardEvent({required this.value});
}

class SelectDefaultAddressEvent extends AddressEditEvent {
  final bool isDefault;
  SelectDefaultAddressEvent({required this.isDefault});
}

class ValidateChanged extends AddressEditEvent {
  final String? fullNameMessage;
  final String? phoneMessage;
  final String? streetMessage;

  ValidateChanged({
    this.fullNameMessage,
    this.phoneMessage,
    this.streetMessage,
  });
}

class EditAddressEvent extends AddressEditEvent {
  final String fullName;
  final String phoneNumber;
  final String province;
  final String district;
  final String ward;
  final String street;
  final bool isDefault;
  final VoidCallback? onCreateSuccess;
  final VoidCallback? onCreateFailure;

  EditAddressEvent({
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
