part of 'technician_statistics_bloc.dart';

class TechnicianStatisticsState extends BaseBlocState {
  final List<TechnicianDailyStatisticsEntity> dailyStatistics;
  final String? userId;
  final TechnicianStatisticsCountHourUserEntity? countUserMonth;
  final TechnicianStatisticsCountClientEntity? countClient;
  final List<TechnicianDailyStatisticsHourEntity> orderStatistics;
  final List<TechnicianStatisticsCountryEntity> countryStatistics;

  TechnicianStatisticsState({
    super.isInitialLoading,
    super.errorMessage,
    super.isLoading,
    this.dailyStatistics = const [],
    this.countUserMonth,
    this.countClient,
    this.userId,
    this.orderStatistics = const [],
    this.countryStatistics = const []
  });

  factory TechnicianStatisticsState.initialize() {
    return TechnicianStatisticsState(isInitialLoading: true);
  }

  TechnicianStatisticsState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    String? userId,
    List<TechnicianDailyStatisticsEntity>? dailyStatistics,
    TechnicianStatisticsCountHourUserEntity? countUserMonth,
    TechnicianStatisticsCountClientEntity? countClient,
    List<TechnicianDailyStatisticsHourEntity>? orderStatistics,
    List<TechnicianStatisticsCountryEntity>? countryStatistics,
  }) {
    return TechnicianStatisticsState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      userId: userId ?? '',
      dailyStatistics: dailyStatistics ?? this.dailyStatistics,
      countUserMonth: countUserMonth ?? this.countUserMonth,
      countClient: countClient ?? this.countClient,
      orderStatistics: orderStatistics ?? this.orderStatistics,
      countryStatistics: countryStatistics ?? this.countryStatistics,
    );
  }
}
