import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/domain/entities/accumulate_entity.dart';
import 'package:glasses/domain/entities/voucher_entity.dart';
import 'package:glasses/domain/entities/voucher_user_entity.dart'; // ✅ dùng đúng entity
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/domain/usecases/accumulate_usecases.dart';
import 'package:glasses/domain/usecases/voucher_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'voucher_list_event.dart';
part 'voucher_list_state.dart';

class VoucherListBloc extends BaseBloc<VoucherListEvent, VoucherListState> {
  final FetchVoucherListUseCase fetchVouchers;
  final FetchVoucherByPointUseCase fetchVouchersByPoint;
  final StorageRepository localStorage;
  final GetReferralCodeUseCase fetchReferralCode;

  VoucherListBloc({
    required this.fetchVouchers,
    required this.fetchVouchersByPoint,
    required this.fetchReferralCode,
    required this.localStorage,
  }) : super(VoucherListState.initialize()) {
    on<InitializeVoucherListEvent>(_onInitialVoucherList);
  }

  FutureOr<void> _onInitialVoucherList(
    InitializeVoucherListEvent event,
    Emitter<VoucherListState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      //Voucher
      List<UserVoucherEntity> userVoucherEntity = await fetchVouchers.exec();
      emit(state.copyWith(userVoucherEntity: userVoucherEntity, isInitialLoading: false));

      //vouchher Mã giảm giá
      List<VoucherEntity> voucherEntity = await fetchVouchersByPoint.exec();
      emit(state.copyWith(
          voucherEntity: voucherEntity, isInitialLoading: false));

      //điểm tích lỹ
      final String? profileId = localStorage.getProfileId();
      if (profileId != null) {
        fetchReferralCode.setParams(profileId);
        final AccumulateEntity? accumulate = await fetchReferralCode.exec();

        emit(state.copyWith(
          isInitialLoading: false,
          accumulate: accumulate,
        ));
      }
    } catch (e) {
      emit(state.copyWith(isInitialLoading: false));
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
  }
}
