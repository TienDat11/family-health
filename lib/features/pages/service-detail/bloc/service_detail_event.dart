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
