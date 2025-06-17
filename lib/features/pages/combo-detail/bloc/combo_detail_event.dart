part of 'combo_detail_bloc.dart';

sealed class ComboDetailEvent extends BaseEvent {}

class FetchComboDetailEvent extends ComboDetailEvent {
  final String id;
  final VoidCallback? onSuccess;
  final VoidCallback? onFailure;

  FetchComboDetailEvent({
    required this.id,
    this.onFailure,
    this.onSuccess,
  });
}

class SelectedPackageEvent extends ComboDetailEvent {
  final PackageComboEntity entity;

  SelectedPackageEvent({required this.entity});
}

class UpdateStarFilterEvent extends ComboDetailEvent {
  final int? starFilter;

  UpdateStarFilterEvent(this.starFilter);
}

class ToggleExpandedEvent extends ComboDetailEvent {
  final bool isExpanded;

  ToggleExpandedEvent(this.isExpanded);
}

class ToggleFavoriteEvent extends ComboDetailEvent {
  final String packageId;
  final VoidCallback? onSuccess;
  final VoidCallback? onFailure;

  ToggleFavoriteEvent({
    required this.packageId,
    this.onSuccess,
    this.onFailure,
  });
}

