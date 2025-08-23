part of 'home_search_result_bloc.dart';

class HomeSearchResultState extends BaseBlocState {
  final List<ComboListEntity> combos;
  final String searchQuery;

  HomeSearchResultState({
    this.combos = const [],
    this.searchQuery = '',
    super.isInitialLoading,
    super.errorMessage,
  });

  HomeSearchResultState copyWith({
    List<ComboListEntity>? combos,
    String? searchQuery,
    bool? isInitialLoading,
    String? errorMessage,
  }) {
    return HomeSearchResultState(
      combos: combos ?? this.combos,
      searchQuery: searchQuery ?? this.searchQuery,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}

class HomeSearchResultInitial extends HomeSearchResultState {
  HomeSearchResultInitial()
      : super(combos: [], searchQuery: '', isInitialLoading: false);
}
