part of 'home_bloc.dart';

sealed class HomeEvent extends BaseEvent {}

class OnInitialize extends HomeEvent {}

class UpdateProfileEvent extends HomeEvent {}

class CheckPackagesFavoriteStatus extends HomeEvent {
  final List<String> packageIds;
  CheckPackagesFavoriteStatus(this.packageIds);
}

class CheckTechniciansFavoriteStatus extends HomeEvent {
  final List<String> technicianIds;
  CheckTechniciansFavoriteStatus(this.technicianIds);
}

class FetchDefaultAddressEvent extends HomeEvent {}
