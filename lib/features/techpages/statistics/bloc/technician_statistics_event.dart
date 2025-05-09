part of 'technician_statistics_bloc.dart';

sealed class TechnicianStatisticsEvent extends BaseEvent {}

class FetchTechnicianDailyStatisticsEvent extends TechnicianStatisticsEvent {
  final VoidCallback? onSuccess;
  final VoidCallback? onFailure;

  FetchTechnicianDailyStatisticsEvent({this.onSuccess, this.onFailure});
}
