part of 'accumulate_point_bloc.dart';

abstract class AccumulatePointEvent extends BaseEvent {}

class InitialAccumulatePointEvent extends AccumulatePointEvent {}

class AddAccumulateCodeEvent extends AccumulatePointEvent {
  final String code;
  final VoidCallback? onSuccess;
  final Function(String?)? onFailure;

  AddAccumulateCodeEvent({
    required this.code,
    this.onFailure,
    this.onSuccess,
  });
}
