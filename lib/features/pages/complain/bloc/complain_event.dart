part of 'complain_bloc.dart';

abstract class ComplainEvent extends BaseEvent {}

class InitialComplainEvent extends ComplainEvent {
  final String? orderId;
  InitialComplainEvent({this.orderId});
}

class OnChangedComplainEvent extends ComplainEvent {
  final String? complain;
  OnChangedComplainEvent({this.complain});
}

class OnChangedComplainTypeEvent extends ComplainEvent {
  final QualityOfServiceComplainType type;
  OnChangedComplainTypeEvent({required this.type});
}

class OnSelectIssueImageEvent extends ComplainEvent {
  final List<XFile> issueImages;
  OnSelectIssueImageEvent({required this.issueImages});
}

class OnSubmitComplainEvent extends ComplainEvent {}
