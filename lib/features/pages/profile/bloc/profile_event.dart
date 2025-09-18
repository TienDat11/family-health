part of 'profile_bloc.dart';

sealed class ProfileEvent extends BaseEvent {}

class ProfileEventInitialize extends ProfileEvent {
  final void Function(bool)? onProfileSuccess;

  ProfileEventInitialize({
    this.onProfileSuccess,
  });
}

class DownloadQRCodeEvent extends ProfileEvent {
  final VoidCallback? onDownloadSuccess;
  final VoidCallback? onDownloadFailure;

  DownloadQRCodeEvent({
    this.onDownloadSuccess,
    this.onDownloadFailure,
  });
}

class ProfileEventLogout extends ProfileEvent {
  final VoidCallback? onLogoutSuccess;
  final VoidCallback? onLogoutFailure;

  ProfileEventLogout({
    this.onLogoutSuccess,
    this.onLogoutFailure,
  });
}

class ProfileEventWithdraw extends ProfileEvent {
  final String profileId;
  final VoidCallback? onWithdrawSuccess;
  final VoidCallback? onWithdrawFailure;

  ProfileEventWithdraw({
    required this.profileId,
    this.onWithdrawSuccess,
    this.onWithdrawFailure,
  });
}

class ValidateChanged extends ProfileEvent {
  final String? fullNameMessage;
  final String? phoneMessage;
  final String? emailMessage;
  final String? genderMessage;
  final String? yearMessage;

  ValidateChanged({
    this.fullNameMessage,
    this.phoneMessage,
    this.emailMessage,
    this.genderMessage,
    this.yearMessage,
  });
}

class SelectBirthdayEvent extends ProfileEvent {
  final DateTime birthday;
  SelectBirthdayEvent({required this.birthday});
}

class SelectGenderEvent extends ProfileEvent {
  final String gender;
  SelectGenderEvent({required this.gender});
}

class SelectAvatarImageEvent extends ProfileEvent {
  final XFile file;
  SelectAvatarImageEvent({required this.file});
}

class ProfileRequestEvent extends ProfileEvent {
  final String? fullName;
  final String? email;
  final String? birth;
  final String? gender;
  final String? phone;
  final VoidCallback? onSuccess;
  final VoidCallback? onFailure;

  ProfileRequestEvent({
    this.fullName,
    this.email,
    this.birth,
    this.gender,
    this.phone,
    this.onSuccess,
    this.onFailure,
  });
}
