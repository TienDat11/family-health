part of 'complain_bloc.dart';

abstract class ComplainEvent extends BaseEvent {}

class InitialComplainEvent extends ComplainEvent {
  final String? orderId;
  final String? transactionId;
  
  InitialComplainEvent({
    this.orderId,
    this.transactionId,
  });
}

class OnChangedComplainEvent extends ComplainEvent {
  final String? complain;
  OnChangedComplainEvent({this.complain});
}

class OnChangedOrderComplainTypeEvent extends ComplainEvent {
  final QualityOfServiceComplainType type;
  OnChangedOrderComplainTypeEvent({required this.type});
}

class OnChangedTransactionComplainTypeEvent extends ComplainEvent {
  final TransactionComplainType type;
  OnChangedTransactionComplainTypeEvent({required this.type});
}

class OnChangedIssueTypeEvent extends ComplainEvent {
  final ComplainIssueType issueType;
  OnChangedIssueTypeEvent({required this.issueType});
}

class OnSelectIssueImageEvent extends ComplainEvent {
  final List<XFile> issueImages;
  OnSelectIssueImageEvent({required this.issueImages});
}

class OnSubmitComplainEvent extends ComplainEvent {
  final String? orderId;
  final String? transactionId;
  final String reason;
  final String description;
  final String issue;
  final VoidCallback? onSuccess;
  final VoidCallback? onFailure;

  OnSubmitComplainEvent({
    this.orderId,
    this.transactionId,
    required this.reason,
    required this.description,
    required this.issue,
    this.onSuccess,
    this.onFailure,
  });
}

// Backward compatibility event
class OnChangedComplainTypeEvent extends ComplainEvent {
  final QualityOfServiceComplainType type;
  OnChangedComplainTypeEvent({required this.type});
}
