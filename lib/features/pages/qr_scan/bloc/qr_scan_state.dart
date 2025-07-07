part of 'qr_scan_bloc.dart';

sealed class QrScanState extends BaseBlocState {
  QrScanState({bool isLoading = false, String? errorMessage}) : super(isLoading: isLoading, errorMessage: errorMessage);
}

class QrScanInitial extends QrScanState {
  QrScanInitial() : super(isLoading: false);
}

class QrScanLoading extends QrScanState {
  QrScanLoading() : super(isLoading: true);
}

class QrScanSuccess extends QrScanState {
  final String referralCode;
  QrScanSuccess(this.referralCode) : super(isLoading: false);
}

class QrScanFailure extends QrScanState {
  final String message;
  QrScanFailure(this.message) : super(isLoading: false, errorMessage: message);
}
