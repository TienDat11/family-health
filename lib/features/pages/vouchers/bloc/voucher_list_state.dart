part of 'voucher_list_bloc.dart';

class VoucherListState extends BaseBlocState {
  final List<UserVoucherEntity> userVoucherEntity;
  final List<VoucherEntity> voucherEntity;
  final AccumulateEntity? accumulate;
  final List<VoucherDetailsEntity> voucherDetailsList;
  final String? userId;

  // Các trạng thái đổi điểm
  final bool isRedeeming;
  final bool redeemSuccess;
  final String? redeemError;

  VoucherListState({
    super.errorMessage,
    super.isInitialLoading,
    super.isLoading,
    this.userVoucherEntity = const [],
    this.voucherEntity = const [],
    this.accumulate,
    this.isRedeeming = false,
    this.redeemSuccess = false,
    this.redeemError,
    this.voucherDetailsList = const [],
    this.userId,
  });

  /// Khởi tạo trạng thái ban đầu
  factory VoucherListState.initialize() {
    return VoucherListState(isInitialLoading: true);
  }

  /// Tạo bản sao với các trường được thay đổi
  VoucherListState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    List<UserVoucherEntity>? userVoucherEntity,
    List<VoucherEntity>? voucherEntity,
    AccumulateEntity? accumulate,
    List<VoucherDetailsEntity>? voucherDetailsList,
    String? userId,
    bool? isRedeeming,
    bool? redeemSuccess,
    String? redeemError, // <== cần xử lý null thông minh hơn
  }) {
    return VoucherListState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      userVoucherEntity: userVoucherEntity ?? this.userVoucherEntity,
      voucherEntity: voucherEntity ?? this.voucherEntity,
      accumulate: accumulate ?? this.accumulate,
      voucherDetailsList: voucherDetailsList ?? this.voucherDetailsList,
      userId: userId ?? this.userId,
      isRedeeming: isRedeeming ?? this.isRedeeming,
      redeemSuccess: redeemSuccess ?? this.redeemSuccess,
      redeemError: redeemError ?? this.redeemError, // ✅ giữ lại nếu không truyền mới
    );
  }
}
