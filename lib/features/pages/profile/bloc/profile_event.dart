part of 'profile_bloc.dart';

sealed class ProfileEvent extends BaseEvent {}

class ProfileEventInitialize extends ProfileEvent {}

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
