part of 'home_bloc.dart';

sealed class HomeEvent extends BaseEvent {}

class OnInitialize extends HomeEvent {}

class UpdateProfileEvent extends HomeEvent {}
