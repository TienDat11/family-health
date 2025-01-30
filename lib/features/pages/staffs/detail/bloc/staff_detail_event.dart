part of 'staff_detail_bloc.dart';

class StaffDetailEvent extends BaseEvent {}

class InitialStaffDetailEvent extends StaffDetailEvent {
  final String id;
  InitialStaffDetailEvent({required this.id});
}
