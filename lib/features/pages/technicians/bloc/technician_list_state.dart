part of 'technician_list_bloc.dart';

class ExpertiseTechnicianListState extends BaseBlocState {
  final TechnicianMode tabSelected;
  final String? address;
  final List<ExpertiseTechnicianDistanceEntity> technicians;
  final String? search;
  final Set<String> favouriteExpertiseIds;
  List<ExpertiseTechnicianDistanceEntity> get entities {
    if (tabSelected == TechnicianMode.favorite) {
      return technicians.where((e) => favouriteExpertiseIds.contains(e.id)).toList();
    }
    return technicians;
  }

  ExpertiseTechnicianListState({
    super.isInitialLoading,
    super.isLoading,
    super.errorMessage,
    this.technicians = const [],
    this.tabSelected = TechnicianMode.nearby,
    this.address,
    this.search,
    this.favouriteExpertiseIds = const {},
  });

  factory ExpertiseTechnicianListState.initial() {
    return ExpertiseTechnicianListState(isInitialLoading: true);
  }

  ExpertiseTechnicianListState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    String? address,
    TechnicianMode? tabSelected,
    List<ExpertiseTechnicianDistanceEntity>? technicians,
    String? search,
    Set<String>? favouriteExpertiseIds,
  }) {
    return ExpertiseTechnicianListState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      address: address ?? this.address,
      technicians: technicians ?? this.technicians,
      tabSelected: tabSelected ?? this.tabSelected,
      search: search ?? this.search,
      favouriteExpertiseIds: favouriteExpertiseIds ?? this.favouriteExpertiseIds,
    );
  }
}
