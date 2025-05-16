import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/requests/change_voucher_params.dart';
import 'package:glasses/data/requests/get_voucher_params.dart';
import 'package:glasses/domain/entities/accumulate_entity.dart';
import 'package:glasses/domain/entities/voucher_details_entity.dart';
import 'package:glasses/domain/entities/voucher_entity.dart';
import 'package:glasses/domain/entities/voucher_user_entity.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/domain/usecases/accumulate_usecases.dart';
import 'package:glasses/domain/usecases/fetch_voucher_details_usecases.dart';
import 'package:glasses/domain/usecases/voucher_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'voucher_list_event.dart';
part 'voucher_list_state.dart';

class VoucherListBloc extends BaseBloc<VoucherListEvent, VoucherListState> {
  final FetchVoucherListUseCase fetchVouchers;
  final FetchVoucherByPointUseCase fetchVouchersByPoint;
  final StorageRepository localStorage;
  final GetReferralCodeUseCase fetchReferralCode;
  final RedeemVoucherUseCase redeemVoucherUseCase;
  final FetchVoucherDetailsUsecases fetchVoucherDetails;

  VoucherListBloc({
    required this.fetchVouchers,
    required this.fetchVouchersByPoint,
    required this.fetchReferralCode,
    required this.localStorage,
    required this.redeemVoucherUseCase,
    required this.fetchVoucherDetails,
  }) : super(VoucherListState.initialize()) {
    on<InitializeVoucherListEvent>(_onInitialVoucherList);
    on<SearchVoucherListEvent>(_onSearchVoucherList);
    on<SearchPointVoucherListEvent>(_onSearchPointVoucherList);
    on<RedeemVoucherEvent>(_onVoucherRedeem);
    on<ResetRedeemStatusEvent>(_onResetRedeemStatus);
  }

  /// Khởi tạo dữ liệu ban đầu: danh sách voucher + điểm tích lũy
  FutureOr<void> _onInitialVoucherList(
    InitializeVoucherListEvent event,
    Emitter<VoucherListState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      final profileId = localStorage.getProfileId();
      emit(state.copyWith(userId: profileId));
      final userVoucherEntity = await fetchVouchers.exec();
      final voucherEntity = await fetchVouchersByPoint.exec();
      final voucherDetailsFutures = voucherEntity.map((v) async {
        fetchVoucherDetails.setParams(v.id);
        return await fetchVoucherDetails.exec();
      }).toList();
      final voucherDetailsList = await Future.wait(voucherDetailsFutures);

      AccumulateEntity? accumulate;
      if (profileId != null) {
        fetchReferralCode.setParams(profileId);
        accumulate = await fetchReferralCode.exec();
      }

      emit(state.copyWith(
        userVoucherEntity: userVoucherEntity,
        voucherEntity: voucherEntity,
        voucherDetailsList: voucherDetailsList,
        accumulate: accumulate,
        userId: profileId,
        isInitialLoading: false,
      ));
    } catch (e) {
      LogUtils.e("Lỗi khởi tạo dữ liệu voucher: $e");
      emit(state.copyWith(isInitialLoading: false));
    }
    LogUtils.methodOut();
  }

  /// Gửi yêu cầu đổi điểm để lấy voucher
  FutureOr<void> _onVoucherRedeem(
    RedeemVoucherEvent event,
    Emitter<VoucherListState> emit,
  ) async {
    try {
      emit(state.copyWith(
          isRedeeming: true, redeemSuccess: false, redeemError: null));

      redeemVoucherUseCase.setParams(
        ChangeVoucherParams(
          code: event.code,
          userId: event.userId,
        ),
      );
      await redeemVoucherUseCase.exec();

      // Reload lại dữ liệu sau khi đổi thành công
      add(InitializeVoucherListEvent());

      emit(state.copyWith(
        isRedeeming: false,
        redeemSuccess: true,
        redeemError: null,
      ));
    } catch (e) {
      LogUtils.e("Đổi điểm thất bại: ${e.toString()}");
      emit(state.copyWith(
        isRedeeming: false,
        redeemSuccess: false,
        redeemError: "Đổi điểm thất bại. Vui lòng thử lại.",
      ));
    }
  }

  /// Reset trạng thái sau khi thông báo đổi điểm đã hiển thị
  FutureOr<void> _onResetRedeemStatus(
    ResetRedeemStatusEvent event,
    Emitter<VoucherListState> emit,
  ) {
    emit(state.copyWith(
      redeemSuccess: false,
      redeemError: null,
    ));
  }

  FutureOr<void> _onSearchVoucherList(
    SearchVoucherListEvent event,
    Emitter<VoucherListState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      emit(state.copyWith(isLoading: true));
      fetchVouchers.setParams(GetVoucherParams(search: event.search));
      final userVoucherEntity = await fetchVouchers.exec();
      emit(state.copyWith(
        userVoucherEntity: userVoucherEntity,
      ));
    } catch (e) {
      LogUtils.e("Lỗi khởi tạo dữ liệu voucher: $e");
    } finally {
      emit(state.copyWith(isLoading: false));
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onSearchPointVoucherList(
    SearchPointVoucherListEvent event,
    Emitter<VoucherListState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      emit(state.copyWith(isLoading: true));
      fetchVouchersByPoint.setParams(GetVoucherParams(search: event.search));
      final voucherEntity = await fetchVouchersByPoint.exec();
      LogUtils.d("voucherEntity.isEmpty::: ${voucherEntity.isEmpty}");
      if (voucherEntity.isEmpty) {
        emit(state.copyWith(
          voucherEntity: [],
          voucherDetailsList: [],
        ));
      } else {
        final voucherDetailsFutures = voucherEntity.map((v) async {
          fetchVoucherDetails.setParams(v.id);
          return await fetchVoucherDetails.exec();
        }).toList();
        final voucherDetailsList = await Future.wait(voucherDetailsFutures);
        emit(state.copyWith(
          voucherEntity: voucherEntity,
          voucherDetailsList: voucherDetailsList,
        ));
      }
    } catch (e) {
      LogUtils.e("Lỗi khởi tạo dữ liệu voucher: $e");
    } finally {
      emit(state.copyWith(isLoading: false));
    }
    LogUtils.methodOut();
  }
}
