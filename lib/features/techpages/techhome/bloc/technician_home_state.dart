part of 'technician_home_bloc.dart';

class TechnicianHomeState extends BaseBlocState {
  final UserModel? profile;
  final AccumulateEntity? accumulate;
  final List<TechnicianOrderEntity> orders;

  TechnicianHomeState({
    super.errorMessage,
    super.isInitialLoading,
    super.isLoading,
    this.profile,
    this.accumulate,
    this.orders = const [],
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
    List<TechnicianOrderEntity>? orders,
  }) {
    return TechnicianHomeState(
      errorMessage: errorMessage ?? this.errorMessage,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      profile: profile ?? this.profile,
      accumulate: accumulate ?? this.accumulate,
      orders: orders ?? this.orders,
    );
  }
}
