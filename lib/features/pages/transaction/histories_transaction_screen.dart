import 'package:auto_route/annotations.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/features/enums/enums.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_fonts.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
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
  @override
  Widget build(BuildContext context) {
    return BaseView(
      header: BackTitleHeader(title: context.transactionHistories),
      body: Column(
        children: <Widget>[
          FilterSearchWidget(
            onFilterPressed: () {},
          ),
          TabBarWidget(
            type: TabBarType.fixed,
            tabItems: TransactionTab.values,
            selected: TransactionTab.allHistoryTransactions,
            onChanged: (newValue) {},
          ),
          Expanded(
            child: ListView.separated(
              itemBuilder: (context, index) {
                return _buildMonthSection(
                  'Tháng 7/2024',
                  [
                    _buildTransactionItem(
                      time: "18:30 20/07/2024",
                      amount: "+100.00 VND",
                      tradingType: TransactionHistoryType.receive,
                      status: StatusTransactionHistoryType.successTransaction,
                      context: context
                    ),
                    _buildTransactionItem(
                        time: "18:30 20/07/2024",
                        amount: "+100.00 VND",
                        tradingType: TransactionHistoryType.deposit,
                        status: StatusTransactionHistoryType.pendingTransaction,
                        context: context
                    ),
                    _buildTransactionItem(
                        time: "18:30 20/07/2024",
                        amount: "-350.00 VND",
                        tradingType: TransactionHistoryType.withdraw,
                        status: StatusTransactionHistoryType.successTransaction,
                        context: context
                    ),
                    _buildTransactionItem(
                        time: "18:30 20/07/2024",
                        amount: "-350.00 VND",
                        tradingType: TransactionHistoryType.withdraw,
                        status: StatusTransactionHistoryType.failureTransaction,
                        context: context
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
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: transactions.length,
            separatorBuilder: (context, index) =>
                SizedBox(height: UISizes.width.w16),
            itemBuilder: (context, index) => transactions[index],
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionItem({
    required String time,
    required String amount,
    required TransactionHistoryType tradingType,
    required StatusTransactionHistoryType status,
    required BuildContext context,
  }) {
    String icon;
    String title;
    switch (tradingType) {
      case TransactionHistoryType.withdraw:
        icon = UISvgs.servicePayment;
        title = context.withdraw;
        break;
      case TransactionHistoryType.deposit:
        icon = UISvgs.addMoneyWallet;
        title = context.deposit;
        break;
      case TransactionHistoryType.receive:
        icon = UISvgs.receiveCommission;
        title = context.receive;
        break;
      default:
        icon = '';
        title = 'Không xác định';
    }

    Color amountColor;
    Color statusColor;
    String statusText;
    switch (status) {
      case StatusTransactionHistoryType.successTransaction:
        amountColor = UIColors.green500;
        statusColor = UIColors.green500;
        statusText = context.successTransaction;
        break;
      case StatusTransactionHistoryType.pendingTransaction:
        amountColor = UIColors.green500;
        statusColor = UIColors.yellow500;
        statusText = context.pendingTransaction;
        break;
      case StatusTransactionHistoryType.failureTransaction:
        amountColor = UIColors.red500;
        statusColor = UIColors.red500;
        statusText = context.failureTransaction;
        break;
      default:
        amountColor = UIColors.text;
        statusColor = UIColors.text;
        statusText = 'Không xác định';
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 36,
                height: 30,
                alignment: Alignment.centerLeft,
                child: SvgPicture.asset(icon, width: 24, height: 24),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  UIText(
                    title: title,
                    titleColor: UIColors.text,
                    titleSize: UISizes.font.sp14,
                    fontWeight: FontWeight.w600,
                  ),
                  UIText(
                    title: time,
                    titleColor: UIColors.title,
                    titleSize: UISizes.font.sp12,
                  ),
                ],
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              UIText(
                title: amount,
                titleColor: amountColor,
                titleSize: UISizes.font.sp14,
                fontWeight: FontWeight.w600,
              ),
              UIText(
                title: statusText,
                titleColor: statusColor,
                titleSize: UISizes.font.sp12,
                fontWeight: FontWeight.w400,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
