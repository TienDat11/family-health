part of 'technician_list_bloc.dart';

class ExpertiseTechnicianListEvent extends BaseEvent {}

class InitialExpertiseTechnicianListEvent extends ExpertiseTechnicianListEvent {
  InitialExpertiseTechnicianListEvent();
}

class RefreshExpertiseTechnicianListEvent extends ExpertiseTechnicianListEvent {
  RefreshExpertiseTechnicianListEvent();
}

class TabChangedEvent extends ExpertiseTechnicianListEvent {
  final TechnicianMode newValue;
  TabChangedEvent({required this.newValue});

}

class SearchExpertiseTechnicianEvent extends ExpertiseTechnicianListEvent {
  final String search;

  SearchExpertiseTechnicianEvent({required this.search});
}

class RefreshTechnicianFavoritesScreenEvent extends ExpertiseTechnicianListEvent {}
