part of 'technician_review_detail_bloc.dart';

sealed class TechnicianReviewDetailEvent extends BaseEvent {}

class FetchTechnicianReviewDetailEvent extends TechnicianReviewDetailEvent {
  final String id;
  FetchTechnicianReviewDetailEvent(this.id);
}

class SubmitTechnicianReviewFeedbackEvent extends TechnicianReviewDetailEvent {
  final String content;
  SubmitTechnicianReviewFeedbackEvent(this.content);
}
