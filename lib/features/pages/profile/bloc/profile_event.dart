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
