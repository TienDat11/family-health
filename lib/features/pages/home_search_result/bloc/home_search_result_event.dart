part of 'home_search_result_bloc.dart';

sealed class HomeSearchResultEvent extends BaseEvent {}

class FetchCombosEvent extends HomeSearchResultEvent {}

class SearchCombosEvent extends HomeSearchResultEvent {
  final String query;
  SearchCombosEvent(this.query);
}
