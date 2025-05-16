part of 'voucher_list_bloc.dart';

/// Base class cho các sự kiện của VoucherListBloc
sealed class VoucherListEvent extends BaseEvent {}

/// Sự kiện khởi tạo toàn bộ danh sách voucher và điểm tích lũy
class InitializeVoucherListEvent extends VoucherListEvent {}

class SearchVoucherListEvent extends VoucherListEvent {
  final String? search;

  SearchVoucherListEvent({
    this.search,
  });
}

class SearchPointVoucherListEvent extends VoucherListEvent {
  final String? search;

  SearchPointVoucherListEvent({
    this.search,
  });
}

/// Sự kiện chỉ khởi tạo điểm tích lũy (nếu cần gọi riêng lẻ)
class InitialAccumulatePointVoucherEvent extends VoucherListEvent {}

/// Sự kiện gửi yêu cầu đổi điểm để lấy voucher (gửi lên API)
class RedeemVoucherEvent extends VoucherListEvent {
  final String code;
  final String userId;

  RedeemVoucherEvent({
    required this.code,
    required this.userId,
  });
}

/// Sự kiện reset lại trạng thái sau khi đổi điểm xong (thành công/thất bại)
class ResetRedeemStatusEvent extends VoucherListEvent {}
