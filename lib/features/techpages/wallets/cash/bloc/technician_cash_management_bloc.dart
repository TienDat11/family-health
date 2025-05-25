import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/requests/statistic_transaction_params.dart';
import 'package:glasses/data/requests/transaction_params.dart';
import 'package:glasses/data/requests/user_transaction_params.dart';
import 'package:glasses/domain/entities/statistic_transaction_entity.dart';
import 'package:glasses/domain/entities/transaction_entity.dart';
import 'package:glasses/domain/entities/user_bank_entity.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/domain/usecases/bank_usecases.dart';
import 'package:glasses/domain/usecases/technician_statistics_country_usecases.dart';
import 'package:glasses/domain/usecases/transaction_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'technician_cash_management_event.dart';
part 'technician_cash_management_state.dart';

class TechnicianCashManagementBloc extends BaseBloc<
    TechnicianCashManagementEvent, TechnicianCashManagementState> {
  final StorageRepository storage;
  final GetUserBanksUseCase fetchUserBanks;
  final TechnicianStatisticsTransactionUseCases fetchTransactionStatistics;

  TechnicianCashManagementBloc({
    required this.storage,
    required this.fetchUserBanks,
    required this.fetchTransactionStatistics,
  }) : super(TechnicianCashManagementState.initialize()) {
    on<InitialTechnicianCashManagementEvent>(_onInitialHistoryTransaction);
  }

  FutureOr<void> _onInitialHistoryTransaction(
    InitialTechnicianCashManagementEvent event,
    Emitter<TechnicianCashManagementState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      // emit(state.copyWith(isInitialLoading: true));
      // List<UserBankEntity> banks = await fetchUserBanks.exec();
      // fetchTransactionStatistics.setParams(StatisticTransactionParams(
      //   userId: storage.getProfileId(),
      //   walletType: WalletType.viFH,
      //   transactionType: TransactionType.thanhToanTienMat,
      // ));
      // StatisticTransactionEntity statistic =
      //     await fetchTransactionStatistics.exec();
      // emit(state.copyWith(banks: banks, statistic: statistic));
    } catch (e) {
      LogUtils.e(e.toString());
    } finally {
      emit(state.copyWith(isInitialLoading: false));
    }
    emit(state.copyWith(isInitialLoading: true));
    List<UserBankEntity> banks = await fetchUserBanks.exec();
    fetchTransactionStatistics.setParams(StatisticTransactionParams(
      userId: storage.getProfileId(),
      walletType: WalletType.viFH,
      transactionType: TransactionType.thanhToanTienMat,
    ));
    StatisticTransactionEntity statistic =
        await fetchTransactionStatistics.exec();
    emit(state.copyWith(banks: banks, statistic: statistic));
    LogUtils.methodOut();
  }

  // FutureOr<void> _onTransactionTabChanged(
  //   TechnicianTransactionTabChangedEvent event,
  //   Emitter<TechnicianHistoryTransactionState> emit,
  // ) async {
  //   LogUtils.methodIn();
  //   try {
  //     emit(state.copyWith(currentTab: event.currentTab));
  //     emit(state.copyWith(isInitialLoading: true));
  //     if (state.currentTab ==
  //         TechnicianTransactionTab.receiveHistoryTransactions) {
  //       fetchHistoryTransactions.setParams(UserTransactionParams(
  //         type: TransactionType.nhanTienDichVu,
  //       ));
  //     } else if (state.currentTab ==
  //         TechnicianTransactionTab.depositHistoryTransactions) {
  //       fetchHistoryTransactions.setParams(UserTransactionParams(
  //         type: TransactionType.napTienViFH,
  //       ));
  //     } else if (state.currentTab ==
  //         TechnicianTransactionTab.withdrawHistoryTransactions) {
  //       fetchHistoryTransactions.setParams(UserTransactionParams(
  //         type: TransactionType.rutTienViFH,
  //       ));
  //     } else if (state.currentTab ==
  //         TechnicianTransactionTab.allHistoryTransactions) {
  //       fetchHistoryTransactions.setParams(UserTransactionParams());
  //     }
  //
  //     List<TransactionEntity> transactions =
  //         await fetchHistoryTransactions.exec();
  //     emit(state.copyWith(
  //       isInitialLoading: false,
  //       transactions: transactions,
  //     ));
  //   } catch (e) {
  //     LogUtils.e(e.toString());
  //     emit(state.copyWith(isInitialLoading: false));
  //   }
  //   LogUtils.methodOut();
  // }
  //
  // FutureOr<void> _onFilterHistoryTransaction(
  //   TechnicianFilterHistoryTransactionEvent event,
  //   Emitter<TechnicianHistoryTransactionState> emit,
  // ) async {
  //   LogUtils.methodIn();
  //   try {
  //     emit(state.copyWith(isInitialLoading: true));
  //     fetchHistoryTransactions.setParams(UserTransactionParams(
  //       startDate: event.filterDateState,
  //       endDate: event.filterDateEnd,
  //       type: event.filterTransactionTypes.firstOrNull,
  //       status: event.filterTransactionStatuses.firstOrNull,
  //     ));
  //     List<TransactionEntity> transactions =
  //         await fetchHistoryTransactions.exec();
  //     emit(state.copyWith(
  //       isInitialLoading: false,
  //       filterDateState: event.filterDateState,
  //       filterDateEnd: event.filterDateEnd,
  //       filterTransactionTypes: event.filterTransactionTypes,
  //       filterTransactionStatuses: event.filterTransactionStatuses,
  //       transactions: transactions,
  //     ));
  //   } catch (e) {
  //     LogUtils.e(e.toString());
  //   }
  //   LogUtils.methodOut();
  // }
}
