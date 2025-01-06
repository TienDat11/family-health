import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/domain/entities/technician_order_entity.dart';
import 'package:glasses/domain/enums/order_status.dart';
import 'package:glasses/domain/usecases/order_usecases.dart';
import 'package:glasses/domain/usecases/profile_usecases.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'technician_home_event.dart';
part 'technician_home_state.dart';

class TechnicianHomeBloc
    extends BaseBloc<TechnicianHomeEvent, TechnicianHomeState> {
  final ProfileGetUseCase fetchProfile;
  final FetchTechnicianOrderListUseCase fetchOrders;

  TechnicianHomeBloc({
    required this.fetchProfile,
    required this.fetchOrders,
  }) : super(TechnicianHomeState.initialize()) {
    on<InitialTechnicianHomeEvent>(_onInitialTechnicianHome);
  }

  FutureOr<void> _onInitialTechnicianHome(
    InitialTechnicianHomeEvent event,
    Emitter<TechnicianHomeState> emit,
  ) async {
    LogUtils.methodIn();

    try {
      UserModel profile = await fetchProfile.exec();

      fetchOrders.setParams(OrderStatus.all);
      if (profile.id.isNotEmpty) {
        fetchOrders.setId(profile.id);
      }
      List<TechnicianOrderEntity> orders = await fetchOrders.exec();

      emit(state.copyWith(
        profile: profile,
        orders: orders,
        isInitialLoading: false,
      ));
    } on Exception catch (e) {
      LogUtils.e(e.toString());
      emit(state.copyWith(
        isInitialLoading: false,
      ));
    }
    LogUtils.methodOut();
  }
}
