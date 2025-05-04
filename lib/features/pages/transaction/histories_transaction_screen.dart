import 'package:auto_route/annotations.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/features/enums/enums.dart';
import 'package:glasses/features/pages/transaction/histories_transaction_item.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/dialogs/history_transaction_list_filter_dialog.dart';
import 'package:glasses/features/widgets/filter_search/filter_search_widget.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/tabbar/tab_bar_widget.dart';

@RoutePage()
class HistoriesTransactionScreen extends StatefulWidget {
  const HistoriesTransactionScreen({super.key});

  @override
  State<HistoriesTransactionScreen> createState() =>
      _HistoriesTransactionScreenState();
}

class _HistoriesTransactionScreenState
    extends State<HistoriesTransactionScreen> {
  TransactionTab currentValue = TransactionTab.allHistoryTransactions;
  @override
  Widget build(BuildContext context) {
    return BaseView(
      header: BackTitleHeader(title: context.transactionHistories),
      body: Column(
        children: <Widget>[
          FilterSearchWidget(
            onFilterPressed: onOrderFilterPressed,
          ),
          TabBarWidget(
            type: TabBarType.fixed,
            tabItems: TransactionTab.values,
            selected: currentValue,
            onChanged: (newValue) {
              setState(() {
                currentValue = newValue;
              });
            },
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.zero,
              itemBuilder: (context, index) {
                return _buildMonthSection(
                  'Tháng 7/2024',
                  [
                    const HistoriesTransactionItem(
                      time: "18:30 20/07/2024",
                      amount: "+100.00 VND",
                      tradingType: TransactionHistoryType.receive,
                      status: StatusTransactionHistoryType.successTransaction,
                      transactionCode: "#15321615562",
                    ),
                    const HistoriesTransactionItem(
                      time: "18:30 20/07/2024",
                      amount: "+100.00 VND",
                      tradingType: TransactionHistoryType.deposit,
                      status: StatusTransactionHistoryType.pendingTransaction,
                      transactionCode: "#15321615562",
                    ),
                    const HistoriesTransactionItem(
                      time: "18:30 20/07/2024",
                      amount: "-350.00 VND",
                      tradingType: TransactionHistoryType.withdraw,
                      status: StatusTransactionHistoryType.successTransaction,
                      transactionCode: "#15321615562",
                    ),
                    const HistoriesTransactionItem(
                      time: "18:30 20/07/2024",
                      amount: "-350.00 VND",
                      tradingType: TransactionHistoryType.withdraw,
                      status: StatusTransactionHistoryType.failureTransaction,
                      transactionCode: "#15321615562",
                    ),
                  ],
                );
              },
              separatorBuilder: (context, index) {
                return SizedBox(height: UISizes.height.h16);
              },
              itemCount: 10,
            ),
          ),
        ],
      ),
    );
  }

  void onOrderFilterPressed() {
    HistoryTransactionListFilterDialog()
      ..initialize(context: context)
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
            shrinkWrap: true,
            itemCount: transactions.length,
            separatorBuilder: (context, index) =>
                SizedBox(height: UISizes.width.w16),
            itemBuilder: (context, index) => transactions[index],
          ),
        ],
      ),
    );
  }
}
