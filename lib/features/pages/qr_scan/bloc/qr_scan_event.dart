part of 'qr_scan_bloc.dart';

sealed class QrScanEvent extends BaseEvent {}

class QrScanStarted extends QrScanEvent {}

class QrScanCodeDetected extends QrScanEvent {
  final String code;
  QrScanCodeDetected(this.code);
}

class QrScanReset extends QrScanEvent {}
