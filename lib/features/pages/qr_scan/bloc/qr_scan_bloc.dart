import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/usecases/auth_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'qr_scan_event.dart';
part 'qr_scan_state.dart';

class QrScanBloc extends BaseBloc<QrScanEvent, QrScanState> {
  final GetUserProfileByQRCodeUseCase getUserProfileByQRCodeUseCase;
  QrScanBloc({required this.getUserProfileByQRCodeUseCase}) : super(QrScanInitial()) {
    on<QrScanCodeDetected>(_onCodeDetected);
    on<QrScanReset>((event, emit) => emit(QrScanInitial()));
  }

  Future<void> _onCodeDetected(
      QrScanCodeDetected event, Emitter<QrScanState> emit) async {
    LogUtils.methodIn(message: 'QR code detected: ${event.code}');
    emit(QrScanLoading());
    if (event.code.isEmpty) {
      emit(QrScanFailure('QR không hợp lệ. Vui lòng thử lại!'));
      LogUtils.e('Empty QR code');
      return;
    }
    try {
      getUserProfileByQRCodeUseCase.setParams(event.code);
      final userQrEntity = await getUserProfileByQRCodeUseCase.exec();
      LogUtils.d('UserQrEntity loaded: referralCode=${userQrEntity.referralCode}');
      if (userQrEntity.referralCode.isNotEmpty) {
        emit(QrScanSuccess(userQrEntity.referralCode));
      } else {
        emit(QrScanFailure('QR không hợp lệ hoặc không có mã giới thiệu.'));
        LogUtils.e('No referralCode in entity');
      }
    } catch (e) {
      emit(QrScanFailure('QR không hợp lệ hoặc không tìm thấy người dùng.'));
      LogUtils.e('Error fetching user by QR: $e');
    }
  }
}
