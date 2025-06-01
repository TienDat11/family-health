import 'dart:async';
import 'dart:ui';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/models/user_qr_model.dart';
import 'package:glasses/domain/entities/user_entity.dart';
import 'package:glasses/domain/entities/user_qr_entity.dart';
import 'package:glasses/domain/usecases/auth_usecases.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'profile_qr_scan_event.dart';
part 'profile_qr_scan_state.dart';

class ProfileQrScanBloc
    extends BaseBloc<ProfileQrScanEvent, ProfileQrScanState> {
  final GetUserProfileByQRCodeUseCase fetchUserByQR;
  ProfileQrScanBloc({
    required this.fetchUserByQR,
  }) : super(ProfileQrScanState.initialize()) {
    on<GetUserProfileByQRCodeEvent>(_onGetUserProfileByQRCode);
  }

  FutureOr<void> _onGetUserProfileByQRCode(
    GetUserProfileByQRCodeEvent event,
    Emitter<ProfileQrScanState> emit,
  ) async {
    try {
      emit(state.copyWith(isLoading: true));
      fetchUserByQR.setParams(event.qrCode);
      final entity = await fetchUserByQR.exec();
      emit(state.copyWith(isLoading: false));
      emit(state.copyWith(user: entity));
      event.onSuccess?.call();
    } catch (e) {
      emit(state.copyWith(isLoading: false));
      event.onFailure?.call();
      LogUtils.e(e.toString());
    }
  }
}
