part of 'service_detail_bloc.dart';

sealed class ServiceDetailEvent extends BaseEvent {}

class FetchServiceDetailEvent extends ServiceDetailEvent {
  final String id;
  final VoidCallback? onSuccess;
  final VoidCallback? onFailure;

  FetchServiceDetailEvent({
    required this.id,
    this.onFailure,
    this.onSuccess,
  });
}

class SelectedPackageEvent extends ServiceDetailEvent {
  final String id;

  SelectedPackageEvent({required this.id});
}

class UpdateStarFilterEvent extends ServiceDetailEvent {
  final int? starFilter;

  UpdateStarFilterEvent(this.starFilter);
}

class ToggleExpandedEvent extends ServiceDetailEvent {
  final bool isExpanded;

  ToggleExpandedEvent(this.isExpanded);
}

class ToggleFavoriteEvent extends ServiceDetailEvent {
  final String packageId;
  final VoidCallback? onSuccess;
  final VoidCallback? onFailure;

  ToggleFavoriteEvent({
    required this.packageId,
    this.onSuccess,
    this.onFailure,
  });
}
