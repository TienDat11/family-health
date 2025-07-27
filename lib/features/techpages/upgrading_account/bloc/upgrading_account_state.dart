part of 'upgrading_account_bloc.dart';

class UpgradingAccountState extends BaseBlocState {
  final List<UpgradeAccountEntity> months;
  final List<UpgradeAccountEntity> years;

  final UpgradeAccountEntity? monthSelected;
  final UpgradeAccountEntity? yearSelected;

  UpgradingAccountState({
    super.errorMessage,
    super.isInitialLoading,
    super.isLoading,
    this.years = const [],
    this.months = const [],
    this.monthSelected,
    this.yearSelected,
  });

  factory UpgradingAccountState.initialize() {
    return UpgradingAccountState(isInitialLoading: false);
  }

  factory UpgradingAccountState.loading() {
    return UpgradingAccountState(isInitialLoading: true);
  }

  factory UpgradingAccountState.unloading() {
    return UpgradingAccountState(isInitialLoading: false);
  }

  UpgradingAccountState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    List<UpgradeAccountEntity>? months,
    List<UpgradeAccountEntity>? years,
    UpgradeAccountEntity? monthSelected,
    UpgradeAccountEntity? yearSelected,
  }) {
    return UpgradingAccountState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      months: months ?? this.months,
      years: years ?? this.years,
      monthSelected: monthSelected ?? this.monthSelected,
      yearSelected: yearSelected ?? this.yearSelected,
    );
  }
}
