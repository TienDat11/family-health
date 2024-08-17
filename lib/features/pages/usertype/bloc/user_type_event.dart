part of 'user_type_bloc.dart';

sealed class UserTypeEvent {}

class UserTypeChanged extends UserTypeEvent {
  final UserType type;
  UserTypeChanged({required this.type});
}
