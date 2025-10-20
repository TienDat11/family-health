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

class RefreshFavoritesStatus extends HomeEvent {
  final FavouriteType? type;
  RefreshFavoritesStatus({this.type});
}

class FetchDefaultAddressEvent extends HomeEvent {}

class UpdateCurrentAddressEvent extends HomeEvent {
  final String fullAddressText;
  final String? province;
  final String? district;
  final String? ward;
  final String? street;
  final bool setAsDefault;
  final double? lat;
  final double? lon;

  UpdateCurrentAddressEvent({
    required this.fullAddressText,
    this.province,
    this.district,
    this.ward,
    this.street,
    required this.setAsDefault,
    this.lat,
    this.lon,
  });
}

class HomeHardResetEvent extends HomeEvent {}
