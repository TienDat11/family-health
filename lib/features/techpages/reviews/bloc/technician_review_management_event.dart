part of 'technician_review_management_bloc.dart';

sealed class TechnicianReviewEvent extends BaseEvent {}

class FetchTechnicianReviewsEvent extends TechnicianReviewEvent {
  final RatingListRequest? params;
  final VoidCallback? onSuccess;
  final VoidCallback? onFailure;

  FetchTechnicianReviewsEvent({
    this.params,
    this.onSuccess,
    this.onFailure,
  });
}

class UpdateStarFilterEvent extends TechnicianReviewEvent {
  final int? starFilter;

  UpdateStarFilterEvent(this.starFilter);
}

class ToggleExpandedEvent extends TechnicianReviewEvent {
  final bool isExpanded;

  ToggleExpandedEvent(this.isExpanded);
}
