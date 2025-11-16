import 'dart:async';
import 'dart:ui';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/domain/entities/technician_daily_statistics_entity.dart';
import 'package:glasses/domain/entities/technician_daily_statistics_hour_entity.dart';
import 'package:glasses/domain/entities/technician_statistics_count_client_entity.dart';
import 'package:glasses/domain/entities/technician_statistics_count_hour_user_entity.dart';
import 'package:glasses/domain/entities/technician_statistics_country_entity.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/domain/usecases/technician_daily_statistics_response_usecases.dart';
import 'package:glasses/domain/usecases/technician_statistics_count_client_usecases.dart';
import 'package:glasses/domain/usecases/technician_statistics_count_work_hour_usecases.dart';
import 'package:glasses/domain/usecases/technician_statistics_country_usecases.dart';
import 'package:glasses/domain/usecases/technician_statistics_order_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:intl/intl.dart';

part 'technician_statistics_event.dart';
part 'technician_statistics_state.dart';

class TechnicianStatisticsBloc
    extends BaseBloc<TechnicianStatisticsEvent, TechnicianStatisticsState> {
  final TechnicianDailyStatisticsResponseUsecases dailyStatisticsUseCase;
  final StorageRepository localStorage;
  final TechnicianStatisticsCountWorkHourUsecases countUserStatisticsUsecase;
  final TechnicianStatisticsCountClientUsecases countClientUsecase;
  final TechnicianStatisticsOrderUsecases orderStatisticsUseCase;
  final TechnicianStatisticsCountryUsecases countryStatisticsUseCase;

  TechnicianStatisticsBloc({
    required this.dailyStatisticsUseCase,
    required this.localStorage,
    required this.countUserStatisticsUsecase,
    required this.countClientUsecase,
    required this.orderStatisticsUseCase,
    required this.countryStatisticsUseCase,
  }) : super(TechnicianStatisticsState.initialize()) {
    on<FetchTechnicianDailyStatisticsEvent>(_onFetchTechnicianDailyStatistics);
  }

  Future<void> _onFetchTechnicianDailyStatistics(
    FetchTechnicianDailyStatisticsEvent event,
    Emitter<TechnicianStatisticsState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));
    try {
      final userId = localStorage.getProfileId();
      if (userId == null || userId.isEmpty) {
        throw Exception('User ID is missing');
      }
      final date = event.date ?? DateTime.now();
      final formatter = DateFormat('yyyy-MM-dd');
      final dateStr = formatter.format(date);
      final params = TechnicianStatisticsParams(userId: userId, date: dateStr);
      dailyStatisticsUseCase.setParams(params);
      orderStatisticsUseCase.setParams(params);
      countryStatisticsUseCase.setParams(params);
      countUserStatisticsUsecase.setParams(params);
      countClientUsecase.setParams(params);
      final results = await Future.wait([
        dailyStatisticsUseCase.exec(),
        countUserStatisticsUsecase.exec(),
        countClientUsecase.exec(),
        orderStatisticsUseCase.exec(),
        countryStatisticsUseCase.exec(),
      ]);
      final dailyStats = results[0] as List<TechnicianDailyStatisticsEntity>;
      final countStats = results[1] as TechnicianStatisticsCountHourUserEntity;
      final countClient = results[2] as TechnicianStatisticsCountClientEntity;
      final orderStatistics =
          results[3] as List<TechnicianDailyStatisticsHourEntity>;
      final countryStatistics =
          results[4] as List<TechnicianStatisticsCountryEntity>;
      emit(state.copyWith(
          isLoading: false,
          isInitialLoading: false,
          dailyStatistics: dailyStats,
          countUserMonth: countStats,
          userId: userId,
          countClient: countClient,
          orderStatistics: orderStatistics,
          countryStatistics: countryStatistics));
      event.onSuccess?.call();
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        isInitialLoading: false,
        errorMessage: e.toString(),
      ));
      event.onFailure?.call();
      LogUtils.d(e.toString());
    }
  }
}
