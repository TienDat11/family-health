part of 'technician_home_bloc.dart';

class TechnicianHomeState extends BaseBlocState {
  final UserModel? profile;
  final AccumulateEntity? accumulate;
  final List<TechnicianOrderEntity?> orders;
  final bool isReceiveTourOn;
  final bool isReceiveTourUpdating;
  final String? toast;
  final double? syncedLat;
  final double? syncedLon;

  TechnicianHomeState({
    super.errorMessage,
    super.isInitialLoading,
    super.isLoading,
    this.profile,
    this.accumulate,
    this.orders = const [],
    this.isReceiveTourOn = false,
    this.isReceiveTourUpdating = false,
    this.toast,
    this.syncedLat,
    this.syncedLon,
  });

  factory TechnicianHomeState.initialize() {
    return TechnicianHomeState(isInitialLoading: true);
  }

  TechnicianHomeState copyWith({
    String? errorMessage,
    bool? isInitialLoading,
    bool? isLoading,
    UserModel? profile,
    AccumulateEntity? accumulate,
    List<TechnicianOrderEntity?>? orders,
    bool? isReceiveTourOn,
    bool? isReceiveTourUpdating,
    String? toast,
    double? syncedLat,
    double? syncedLon,
  }) {
    return TechnicianHomeState(
      errorMessage: errorMessage ?? this.errorMessage,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      profile: profile ?? this.profile,
      accumulate: accumulate ?? this.accumulate,
      orders: orders ?? this.orders,
      isReceiveTourOn: isReceiveTourOn ?? this.isReceiveTourOn,
      isReceiveTourUpdating:
          isReceiveTourUpdating ?? this.isReceiveTourUpdating,
      toast: toast,
      syncedLat: syncedLat ?? this.syncedLat,
      syncedLon: syncedLon ?? this.syncedLon,
    );
  }
}
