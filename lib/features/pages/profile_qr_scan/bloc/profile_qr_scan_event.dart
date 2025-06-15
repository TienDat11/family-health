part of 'profile_qr_scan_bloc.dart';

class ProfileQrScanEvent extends BaseEvent {}

class GetUserProfileByQRCodeEvent extends ProfileQrScanEvent {
  final String qrCode;
  final VoidCallback? onSuccess;
  final VoidCallback? onFailure;

  GetUserProfileByQRCodeEvent({
    required this.qrCode,
    this.onSuccess,
    this.onFailure,
  });
}
