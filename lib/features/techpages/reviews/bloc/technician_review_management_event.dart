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

class FetchInitalTechnicianReviewsEvent extends TechnicianReviewEvent {
  final VoidCallback? onSuccess;
  final VoidCallback? onFailure;

  FetchInitalTechnicianReviewsEvent({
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

class ApplyReviewFilterEvent extends TechnicianReviewEvent {
  final DateTime? date;
  final int? star;
  final String? status;
  final VoidCallback? onDone;
  ApplyReviewFilterEvent({this.date, this.star, this.status, this.onDone});
}

class ResetReviewFiltersEvent extends TechnicianReviewEvent {
  final VoidCallback? onDone;
  ResetReviewFiltersEvent({this.onDone});
}
