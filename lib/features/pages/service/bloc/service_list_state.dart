part of 'service_list_bloc.dart';

class ServiceListState extends BaseBlocState {
  final int currentPackagePage;
  final int currentComboPage;
  final bool hasPackageReachedEnd;
  final bool hasComboReachedEnd;
  final List<ServiceListEntity> packages;
  final List<ComboListEntity> combos;

  final bool isSingleRefreshing;
  final bool isSingleLoadingMore;

  final bool isComboRefreshing;
  final bool isComboLoadingMore;

  ServiceListState({
    super.isInitialLoading,
    super.errorMessage,
    super.isLoading,
    this.currentPackagePage = 1,
    this.currentComboPage = 1,
    this.hasPackageReachedEnd = false,
    this.hasComboReachedEnd = false,
    required this.packages,
    required this.combos,
    this.isSingleRefreshing = false,
    this.isSingleLoadingMore = false,
    this.isComboRefreshing = false,
    this.isComboLoadingMore = false,
  });

  factory ServiceListState.initialize() {
    return ServiceListState(packages: [], combos: [], isInitialLoading: true);
  }

  ServiceListState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    int? currentPackagePage,
    int? currentComboPage,
    List<ServiceListEntity>? packages,
    List<ComboListEntity>? combos,
    bool? hasPackageReachedEnd,
    bool? hasComboReachedEnd,
    bool? isSingleRefreshing,
    bool? isSingleLoadingMore,
    bool? isComboRefreshing,
    bool? isComboLoadingMore,
  }) {
    return ServiceListState(
      isLoading: isLoading ?? this.isLoading,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      currentPackagePage: currentPackagePage ?? this.currentPackagePage,
      currentComboPage: currentComboPage ?? this.currentComboPage,
      packages: packages ?? this.packages,
      combos: combos ?? this.combos,
      hasPackageReachedEnd: hasPackageReachedEnd ?? this.hasPackageReachedEnd,
      hasComboReachedEnd: hasComboReachedEnd ?? this.hasComboReachedEnd,
      isSingleRefreshing: isSingleRefreshing ?? this.isSingleRefreshing,
      isSingleLoadingMore: isSingleLoadingMore ?? this.isSingleLoadingMore,
      isComboRefreshing: isComboRefreshing ?? this.isComboRefreshing,
      isComboLoadingMore: isComboLoadingMore ?? this.isComboLoadingMore,
    );
  }

  ServiceListState startSinglePackageRefreshing() {
    return copyWith(isSingleRefreshing: true);
  }

  ServiceListState endSinglePackageRefreshing() {
    return copyWith(isSingleRefreshing: false);
  }

  ServiceListState startComboPackageRefreshing() {
    return copyWith(isComboRefreshing: true);
  }

  ServiceListState endComboPackageRefreshing() {
    return copyWith(isComboRefreshing: false);
  }

  ServiceListState initialLoading() {
    return copyWith(isInitialLoading: true);
  }

  ServiceListState hideInitialLoading() {
    return copyWith(isInitialLoading: false);
  }

  ServiceListState startComboPackageLoadingMore() {
    return copyWith(isComboLoadingMore: true);
  }

  ServiceListState endComboPackageLoadingMore() {
    return copyWith(isComboLoadingMore: false);
  }

  ServiceListState startSinglePackageLoadingMore() {
    return copyWith(isSingleLoadingMore: true);
  }

  ServiceListState endSinglePackageLoadingMore() {
    return copyWith(isSingleLoadingMore: false);
  }
}
