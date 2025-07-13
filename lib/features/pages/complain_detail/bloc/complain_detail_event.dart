part of 'complain_detail_bloc.dart';

sealed class ComplainDetailEvent extends BaseEvent {}

class ComplainDetailStarted extends ComplainDetailEvent {
  final String complainId;
  ComplainDetailStarted(this.complainId);
} 