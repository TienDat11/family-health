part of 'service_list_bloc.dart';

class ServiceListState extends BaseBlocState {
  final int currentPage;
  final List<ServiceListEntity> entities;
  final bool hasReachedEnd;

  ServiceListState({
    super.isInitialLoading,
    super.errorMessage,
    super.isLoading,
    this.currentPage = 1,
    this.entities = const [],
    this.hasReachedEnd = false,
  });

  factory ServiceListState.initialize() {
    return ServiceListState();
  }

  ServiceListState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    int? currentPage,
    List<ServiceListEntity>? entities,
    bool? hasReachedEnd,
  }) {
    return ServiceListState(
      isLoading: isLoading ?? this.isLoading,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      currentPage: currentPage ?? this.currentPage,
      entities: entities ?? this.entities,
      hasReachedEnd: hasReachedEnd ?? this.hasReachedEnd,
    );
  }

  ServiceListState initialLoading() {
    return copyWith(isInitialLoading: true);
  }

  ServiceListState hideInitialLoading() {
    return copyWith(isInitialLoading: false);
  }
}
