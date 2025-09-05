import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/data/models/fh_wallet_model.dart';
import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/data/requests/transaction_params.dart';
import 'package:glasses/domain/entities/fh_wallet_entity.dart';
import 'package:glasses/domain/entities/transaction_entity.dart';
import 'package:glasses/domain/entities/upgrade_account_entity.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/transaction/histories_transaction_item.dart';
import 'package:glasses/features/shared/money_utils.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/techpages/techhome/bloc/technician_home_bloc.dart';
import 'package:glasses/features/techpages/upgrading_account/bloc/upgrading_account_bloc.dart';
import 'package:glasses/features/techpages/upgrading_account/widgets/iam_list_page_view.dart';
import 'package:glasses/features/techpages/upgrading_account/widgets/iam_list_tabbar.dart';
import 'package:glasses/features/techpages/upgrading_account_history/bloc/upgrading_account_transaction_bloc.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/dialogs/history_cash_transaction_list_filter_dialog.dart';
import 'package:glasses/features/widgets/filter_search/filter_search_widget.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/tabbar/tab_bar_widget.dart';
import 'package:glasses/shared/utils/datetime_utils.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:glasses/shared/utils/toast_utils.dart';

@RoutePage()
class UpgradingAccountHistoriesScreen extends StatefulWidget {
  const UpgradingAccountHistoriesScreen({super.key});

  @override
  State<UpgradingAccountHistoriesScreen> createState() =>
      _UpgradingAccountHistoriesScreenState();
}

class _UpgradingAccountHistoriesScreenState
    extends State<UpgradingAccountHistoriesScreen>
    with
        SingleTickerProviderStateMixin,
        HistoryCashTransactionListFilterDialogDelegate {
  late UpgradingAccountTransactionBloc _bloc;
  @override
  void initState() {
    _bloc = featureLocator.get<UpgradingAccountTransactionBloc>();
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(FetchUpgradeAccountTransactionEvent());
    });
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      header: const BackTitleHeader(
        title: "Lịch sử nâng cấp",
      ),
      body: Container(
        color: UIColors.gray50,
        child: Column(
          children: [
            FilterSearchWidget(
              onFilterPressed: onOrderFilterPressed,
              onSearchPressed: (searchTerm) {
                _bloc.add(PerformSearchEvent(searchTerm));
              },
              onReset: () {
                _bloc.add(PerformSearchEvent(""));
              },
            ),
            BlocSelector<UpgradingAccountTransactionBloc,
                UpgradingAccountTransactionState, TechnicianCashTransactionTab>(
              selector: (state) => state.tab,
              builder: (_, currentTab) {
                return TabBarWidget(
                  type: TabBarType.fixed,
                  tabItems: TechnicianCashTransactionTab.values,
                  selected: currentTab,
                  onChanged: (newValue) {
                    if (newValue != currentTab) {
                      _bloc.add(UpgradeAccountTransactionTabChangedEvent(
                        tab: newValue,
                      ));
                    }
                  },
                );
              },
            ),
            Expanded(
              child: BlocSelector<
                  UpgradingAccountTransactionBloc,
                  UpgradingAccountTransactionState,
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
                                TransactionType.nangCapTaiKhoan,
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
      ),
    );
  }

  void onOrderFilterPressed() {
    HistoryCashTransactionListFilterDialog(
      startDate: _bloc.state.filterDateStart,
      endDate: _bloc.state.filterDateEnd,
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
  void onApply({DateTime? startDate, DateTime? endDate}) {
    LogUtils.methodIn(message: "START_DATE::: $startDate");
    LogUtils.methodIn(message: "END_DATE::: $endDate");
    _bloc.add(FilterUpgradeAccountTransactionEvent(
      filterDateStart: startDate,
      filterDateEnd: endDate,
    ));
  }
}
