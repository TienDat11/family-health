part of 'review_bloc.dart';

abstract class ReviewEvent extends BaseEvent {}

class InitialReviewEvent extends ReviewEvent {
  final String orderId;

  InitialReviewEvent(this.orderId);
}

class SubmitReviewEvent extends ReviewEvent {
  final List<RatingEntity> ratings;
  SubmitReviewEvent(this.ratings);
}
