import 'package:freezed_annotation/freezed_annotation.dart';

enum StatusNotification {
  @JsonValue('tinNhan')
  Chat,

  @JsonValue('donHang')
  Order,

  @JsonValue('lich')
  Schedule,

  @JsonValue('suaChua')
  Repair,

  @JsonValue('danhGia')
  Rating,

  @JsonValue('muaCombo')
  BuyCombo,

  @JsonValue('xetDuyet')
  Approval,

  @JsonValue('khieuNai')
  Complaint,

  @JsonValue('dangKyMoi')
  NewSignUp,

  @JsonValue('ctvKtvMoi')
  NewCtvKtv,

  @JsonValue('giaoDich')
  Transaction,

  @JsonValue('huyDonHang')
  CancelOrder,

  @JsonValue('xacNhanDonHang')
  ConfirmOrder,

  @JsonValue('truyenHinhTrucTiep')
  LiveStream,

  @JsonValue('trungThuongSoMayMan')
  LuckyNumber,

  @JsonValue('unknown')
  Unknown,
}
