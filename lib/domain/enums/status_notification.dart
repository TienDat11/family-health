import 'package:freezed_annotation/freezed_annotation.dart';

enum StatusNotification {
  @JsonValue('dangKyMoi')
  NewSignUp,

  @JsonValue('ctvKtvMoi')
  NewCtvKtv,

  @JsonValue('suaChua')
  Repair,

  @JsonValue('danhGia')
  Rating,

  @JsonValue('giaoDich')
  Transaction,

  @JsonValue('donHang')
  Order,

  @JsonValue('tinNhan')
  Chat,

  @JsonValue('xetDuyet')
  Approval,

  @JsonValue('lich')
  Schedule,

  @JsonValue('xacNhanDonHang')
  ConfirmOrder,

  @JsonValue('khieuNai')
  Complaint,

  @JsonValue('muaCombo')
  BuyCombo,

  @JsonValue('truyenHinhTrucTiep')
  LiveStream,

  @JsonValue('trungThuongSoMayMan')
  LuckyNumber,

  @JsonValue('unknown')
  Unknown,
}
