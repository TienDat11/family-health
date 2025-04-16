  // import 'dart:async';

  // import 'package:flutter_bloc/flutter_bloc.dart';
  // import 'package:glasses/core/base_bloc.dart';
  // import 'package:glasses/core/base_event.dart';
  // import 'package:glasses/core/base_state.dart';
  // import 'package:glasses/domain/entities/voucher_user_entity.dart';
  // import 'package:glasses/domain/usecases/voucher_usecases.dart';
  // import 'package:glasses/shared/utils/log_utils.dart';

  // part 'voucher_details_event.dart';
  // part 'voucher_details_state.dart';

  // class VoucherDetailsBloc
  //     extends BaseBloc<VoucherDetailsEvent, VoucherDetailsState> {
  //   final FetchVoucherDetailUseCase fetchVoucherDetail;

  //   VoucherDetailsBloc({
  //     required this.fetchVoucherDetail,
  //   }) : super(VoucherDetailsState.initialize()) {
  //     on<InitialVoucherDetailEvent>(_onLoadVoucherDetails);
  //   }

  //   FutureOr<void> _onLoadVoucherDetails(
  //     InitialVoucherDetailEvent event,
  //     Emitter<VoucherDetailsState> emit,
  //   ) async {
  //     LogUtils.methodIn();
  //     try {
  //       fetchVoucherDetail.setParams(event.entity.id);
  //       UserVoucherEntity entity = await fetchVoucherDetail.exec();
  //       emit(state.copyWith(
  //         isInitialLoading: false,
  //         entity: entity,
  //       ));
  //     } catch (e) {
  //       LogUtils.e(e.toString());
  //       emit(state.copyWith(isInitialLoading: false));
  //     }
  //     LogUtils.methodOut();
  //   }
  // }
