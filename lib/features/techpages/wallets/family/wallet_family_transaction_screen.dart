import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/data/requests/transaction_params.dart';
import 'package:glasses/domain/entities/transaction_entity.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/transaction/histories_transaction_item.dart';
import 'package:glasses/features/shared/money_utils.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/techpages/wallets/commission/transaction_bloc/wallet_commission_transaction_bloc.dart';
import 'package:glasses/features/techpages/wallets/family/transaction_bloc/wallet_family_transaction_bloc.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/dialogs/history_wallet_family_transaction_list_filter_dialog.dart';
import 'package:glasses/features/widgets/filter_search/filter_search_widget.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/tabbar/tab_bar_widget.dart';
import 'package:glasses/shared/utils/datetime_utils.dart';
import 'package:glasses/shared/utils/log_utils.dart';

@RoutePage()
class WalletFamilyTransactionScreen extends StatefulWidget {
  const WalletFamilyTransactionScreen({super.key});

  @override
  State<WalletFamilyTransactionScreen> createState() =>
      _WalletFamilyTransactionScreenState();
}

class _WalletFamilyTransactionScreenState
    extends State<WalletFamilyTransactionScreen>
    with HistoryWalletFamilyTransactionListFilterDialogDelegate {
  late WalletFamilyTransactionBloc _bloc;

  @override
  void initState() {
    _bloc = featureLocator.get<WalletFamilyTransactionBloc>();
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(InitialWalletFamilyTransactionEvent());
    });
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
            onSearchPressed: (searchTerm) {
              _bloc.add(PerformSearchWalletFamilyEvent(searchTerm));
            },
            onReset: () {
              _bloc.add(PerformSearchWalletFamilyEvent(""));
            },
          ),
          BlocSelector<WalletFamilyTransactionBloc,
              WalletFamilyTransactionState, TechnicianFamilyTransactionTab>(
            selector: (state) => state.currentTab,
            builder: (_, currentTab) {
              return TabBarWidget(
                type: TabBarType.floating,
                tabItems: TechnicianFamilyTransactionTab.values,
                selected: currentTab,
                onChanged: (newValue) {
                  if (newValue != currentTab) {
                    _bloc.add(ChangeTabWalletFamilyTransactionEvent(
                      currentTab: newValue,
                    ));
                  }
                },
              );
            },
          ),
          Expanded(
            child: BlocSelector<
                WalletFamilyTransactionBloc,
                WalletFamilyTransactionState,
                Map<DateTime, List<TransactionEntity>>>(
              selector: (state) => state.monthTransactions,
              builder: (_, monthTransactions) {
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
                          type: transaction.type ??
                              TransactionType.thanhToanDonHang,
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
    HistoryWalletFamilyTransactionListFilterDialog(
      startDate: _bloc.state.filterDateStart,
      endDate: _bloc.state.filterDateEnd,
      selectedStatus: _bloc.state.filterTransactionStatus,
      selectedType: _bloc.state.filterTransactionType,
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
    _bloc.add(TechnicianFilterHistoryWalletFamilyTransactionEvent(
      filterDateStart: startDate,
      filterDateEnd: endDate,
      filterTransactionType: selectedType,
      filterTransactionStatus: selectedStatus,
    ));
  }
}
