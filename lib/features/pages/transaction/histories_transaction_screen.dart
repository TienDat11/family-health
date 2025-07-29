import 'dart:async';

import 'package:auto_route/annotations.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/data/requests/transaction_params.dart';
import 'package:glasses/domain/entities/transaction_entity.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/transaction/bloc/history_transaction_bloc.dart';
import 'package:glasses/features/pages/transaction/bloc/history_transaction_event.dart';
import 'package:glasses/features/pages/transaction/bloc/history_transaction_state.dart';
import 'package:glasses/features/pages/transaction/histories_transaction_item.dart';
import 'package:glasses/features/pages/transaction/histories_transaction_dialog_details.dart';
import 'package:glasses/features/shared/money_utils.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/dialogs/history_transaction_list_filter_dialog.dart';
import 'package:glasses/features/widgets/filter_search/filter_search_widget.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/tabbar/tab_bar_widget.dart';
import 'package:glasses/shared/utils/datetime_utils.dart';
import 'package:glasses/shared/utils/log_utils.dart';

@RoutePage()
class HistoriesTransactionScreen extends StatefulWidget {
  const HistoriesTransactionScreen({super.key});

  @override
  State<HistoriesTransactionScreen> createState() =>
      _HistoriesTransactionScreenState();
}

class _HistoriesTransactionScreenState extends State<HistoriesTransactionScreen>
    with HistoryTransactionListFilterDelegate {
  late HistoryTransactionBloc _bloc;
  String? pendingTransactionId;
  Timer? _debounce;

  @override
  void initState() {
    _bloc = featureLocator.get<HistoryTransactionBloc>();
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(InitialHistoryTransactionEvent());
      final uri = Uri.parse(ModalRoute.of(context)?.settings.name ?? '');
      final transactionId = uri.queryParameters['transactionId'];
      if (transactionId != null && transactionId.isNotEmpty) {
        pendingTransactionId = transactionId;
      }
    });
  }

  TransactionEntity? _findTransactionById(String id) {
    final allTransactions =
        _bloc.state.monthTransactions.values.expand((e) => e);
    try {
      return allTransactions.firstWhere((t) => t.code == id || t.id == id);
    } catch (_) {
      return null;
    }
  }

  void _showTransactionDialog(
      BuildContext context, TransactionEntity transaction) {
    HistoriesTransactionDialog(
      time: DatetimeUtils.formatDateTime(date: transaction.date),
      amount:
          MoneyUtils.getServiceMoney(price: transaction.amount, discount: 0),
      tradingType: transaction.type is TransactionHistoryType
          ? transaction.type as TransactionHistoryType
          : TransactionHistoryType.withdraw,
      status: transaction.status ?? StatusTransactionHistoryType.dangXuLy,
      transactionCode: transaction.code,
    )
      ..initialize(context: context)
      ..show();
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      header: BackTitleHeader(title: context.transactionHistories),
      body: Column(
        children: <Widget>[
          FilterSearchWidget(
            onFilterPressed: onOrderFilterPressed,
            onSearchChanged: _onSearchChanged,
          ),
          BlocSelector<HistoryTransactionBloc, HistoryTransactionState,
              HistoryTransactionTab>(
            selector: (state) => state.currentTab,
            builder: (_, currentTab) {
              return TabBarWidget(
                type: TabBarType.floating,
                tabItems: HistoryTransactionTab.values,
                selected: currentTab,
                onChanged: (newValue) {
                  if (newValue != currentTab) {
                    _bloc.add(TransactionTabChangedEvent(currentTab: newValue));
                  }
                },
              );
            },
          ),
          Expanded(
            child: BlocSelector<HistoryTransactionBloc, HistoryTransactionState,
                Map<DateTime, List<TransactionEntity>>>(
              selector: (state) => state.monthTransactions,
              builder: (_, monthTransactions) {
                if (pendingTransactionId != null) {
                  final transaction =
                      _findTransactionById(pendingTransactionId!);
                  if (transaction != null) {
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      _showTransactionDialog(context, transaction);
                    });
                    pendingTransactionId = null;
                  }
                }
                final entries = monthTransactions.entries.toList()
                  ..sort((a, b) => b.key.compareTo(a.key));
                return ListView.separated(
                  padding: EdgeInsets.symmetric(vertical: UISizes.height.h16),
                  itemBuilder: (context, index) {
                    final entry = entries[index];
                    final date = entry.key;
                    final transactions = entry.value;
                    return _buildMonthSection(
                        DatetimeUtils.toMonthYear(context, date), [
                      ...transactions.map((transaction) {
                        return HistoriesTransactionItem(
                          time: DatetimeUtils.formatDateTime(
                            date: transaction.date,
                          ),
                          amount: MoneyUtils.getServiceMoney(
                            price: transaction.amount,
                            discount: 0,
                          ),
                          title: transaction.title,
                          type: transaction.type ?? TransactionType.rutTienViFH,
                          status: transaction.status ??
                              StatusTransactionHistoryType.dangXuLy,
                          transactionCode: transaction.code,
                        );
                      })
                    ]);
                  },
                  separatorBuilder: (context, index) {
                    return SizedBox(height: UISizes.height.h16);
                  },
                  itemCount: entries.length,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void onOrderFilterPressed() {
    HistoryTransactionListFilterDialog(
      startDate: _bloc.state.filterDateState,
      endDate: _bloc.state.filterDateEnd,
      selectedType: _bloc.state.filterTransactionType,
      selectedStatus: _bloc.state.filterTransactionStatus,
    )
      ..initialize(context: context)
      ..delegate = this
      ..show();
  }

  Widget _buildMonthSection(String monthTitle, List<Widget> transactions) {
    return Container(
      decoration: BoxDecoration(color: UIColors.white),
      padding: EdgeInsets.all(UISizes.width.w16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.only(left: UISizes.width.w16),
            child: UIText(
              title: monthTitle,
              fontStyle: FontStyle.italic,
              titleColor: UIColors.primaryColor,
              titleSize: UISizes.font.sp14,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: UISizes.width.w16),
          ListView.separated(
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: transactions.length,
            separatorBuilder: (context, index) {
              return SizedBox(height: UISizes.height.h16);
            },
            itemBuilder: (context, index) => transactions[index],
          ),
        ],
      ),
    );
  }

  @override
  void onApply({
    DateTime? startDate,
    DateTime? endDate,
    TransactionType? selectedType,
    StatusTransactionHistoryType? selectedStatus,
  }) {
    LogUtils.methodIn(message: "START_DATE::: $startDate");
    LogUtils.methodIn(message: "END_DATE::: $endDate");
    LogUtils.methodIn(message: "TYPES::: $selectedType");
    LogUtils.methodIn(message: "STATUSES::: $selectedStatus");
    _bloc.add(FilterHistoryTransactionEvent(
      filterDateState: startDate,
      filterDateEnd: endDate,
      filterTransactionType: selectedType,
      filterTransactionStatus: selectedStatus,
    ));
  }

  void _onSearchChanged(String searchTerm) {
    if (_debounce?.isActive ?? false) _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      _bloc.add(UpdateSearchTermEvent(searchTerm));
    });
  }
}
