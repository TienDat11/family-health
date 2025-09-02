import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/core/event_bus.dart';
import 'package:glasses/data/models/fh_wallet_model.dart';
import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/data/requests/technician_toggle_receive_tour_request.dart';
import 'package:glasses/domain/entities/accumulate_entity.dart';
import 'package:glasses/domain/entities/technician_order_entity.dart';
import 'package:glasses/domain/enums/order_status.dart';
import 'package:glasses/domain/usecases/accumulate_usecases.dart';
import 'package:glasses/domain/usecases/order_usecases.dart';
import 'package:glasses/domain/usecases/profile_usecases.dart';
import 'package:glasses/domain/usecases/technician_toggle_receive_tour_usecase.dart';
import 'package:glasses/features/common/fh_wallet_bloc/fh_wallet_bloc.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'technician_home_event.dart';
part 'technician_home_state.dart';

class TechnicianHomeBloc
    extends BaseBloc<TechnicianHomeEvent, TechnicianHomeState> {
  final EventBus _eventBus = EventBus();
  final ProfileGetUseCase fetchProfile;
  final FetchTechnicianOrderListUseCase fetchOrders;
  final GetReferralCodeUseCase fetchReferralCode;
  final TechnicianToggleReceiveTourUseCase toggleReceiveTour;

  TechnicianHomeBloc({
    required this.fetchProfile,
    required this.fetchOrders,
    required this.fetchReferralCode,
    required this.toggleReceiveTour,
  }) : super(TechnicianHomeState.initialize()) {
    on<InitialTechnicianHomeEvent>(_onInitialTechnicianHome);
    on<TechnicianToggleReceiveTourEvent>(_onToggleReceiveTour);
  }

  FutureOr<void> _onInitialTechnicianHome(
    InitialTechnicianHomeEvent event,
    Emitter<TechnicianHomeState> emit,
  ) async {
    LogUtils.methodIn();

    UserModel profile = await fetchProfile.exec();
    AccumulateEntity? accumulate;
    if (profile.wallet?.model?.toEntity() != null) {
      _eventBus.emitFhWalletUpdate(profile.wallet!.model!.toEntity());
    }

    if (profile.id.isNotEmpty) {
      fetchOrders.setId(profile.id);
      fetchReferralCode.setParams(profile.id);
      accumulate = await fetchReferralCode.exec();
    }
    fetchOrders.setParams(OrderStatus.all);
    List<TechnicianOrderEntity> orders = await fetchOrders.exec();

    emit(state.copyWith(
      profile: profile,
      orders: orders,
      accumulate: accumulate,
      isInitialLoading: false,
    ));

    // try {
    //   UserModel profile = await fetchProfile.exec();
    //   AccumulateEntity? accumulate;
    //   if (profile.wallet?.model?.toEntity() != null) {
    //     _eventBus.emitFhWalletUpdate(profile.wallet!.model!.toEntity());
    //   }
    //
    //   if (profile.id.isNotEmpty) {
    //     fetchOrders.setId(profile.id);
    //     fetchReferralCode.setParams(profile.id);
    //     accumulate = await fetchReferralCode.exec();
    //   }
    //   fetchOrders.setParams(OrderStatus.all);
    //   List<TechnicianOrderEntity> orders = await fetchOrders.exec();
    //
    //   emit(state.copyWith(
    //     profile: profile,
    //     orders: orders,
    //     accumulate: accumulate,
    //     isInitialLoading: false,
    //   ));
    // } on Exception catch (e) {
    //   LogUtils.e(e.toString());
    //   emit(state.copyWith(
    //     isInitialLoading: false,
    //   ));
    // }
    LogUtils.methodOut();
  }

  FutureOr<void> _onToggleReceiveTour(
    TechnicianToggleReceiveTourEvent event,
    Emitter<TechnicianHomeState> emit,
  ) async {
    final bool isOff = !event.enable;
    emit(state.copyWith(isReceiveTourUpdating: true, errorMessage: null));

    try {
      await toggleReceiveTour.exec(
        TechnicianToggleReceiveTourRequest(isTechnicianOff: isOff),
      );

      emit(state.copyWith(
        isReceiveTourOn: event.enable,
        isReceiveTourUpdating: false,
      ));
    } catch (e) {
      LogUtils.e(e.toString());
      emit(state.copyWith(isReceiveTourUpdating: false));
    }
  }
}
