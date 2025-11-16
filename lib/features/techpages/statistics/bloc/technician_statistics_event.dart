part of 'technician_statistics_bloc.dart';

sealed class TechnicianStatisticsEvent extends BaseEvent {}

class FetchTechnicianDailyStatisticsEvent extends TechnicianStatisticsEvent {
  final DateTime? date;
  final VoidCallback? onSuccess;
  final VoidCallback? onFailure;

  FetchTechnicianDailyStatisticsEvent({this.date, this.onSuccess, this.onFailure});
}
