import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/domain/enums/user_type.dart';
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
              padding: EdgeInsets.symmetric(vertical: UISizes.height.h16),
              itemBuilder: (context, index) {
                return _buildMonthSection(
                  'Tháng 7/2024',
                  [
                    _buildTransactionItem(
                      icon: UISvgs.receiveCommission,
                      title: "Nhận tiền hoa hồng",
                      time: "18:30 20/07/2024",
                      amount: "+100.00 VND",
                      amountColor: UIColors.green500,
                      status: "Hoàn Thành",
                      statusColor: UIColors.green500,
                    ),
                    _buildTransactionItem(
                        icon: UISvgs.addMoneyWallet,
                        title: 'Nạp tiền vào ví',
                        time: "18:30 20/07/2024",
                        amount: '+ 100.00 VND',
                        amountColor: UIColors.green500,
                        status: 'Đang xử lý',
                        statusColor: UIColors.yellow500),
                    _buildTransactionItem(
                      icon: UISvgs.servicePayment,
                      title: "Nạp tiền vào ví",
                      time: "18:30 20/07/2024",
                      amount: "-350.00 VND",
                      amountColor: UIColors.red500,
                      status: "Thất bại",
                      statusColor: UIColors.red500,
                    ),
                    _buildTransactionItem(
                      icon: UISvgs.servicePayment,
                      title: "Nhận tiền hoa hồng",
                      time: "18:30 20/07/2024",
                      amount: "-350.00 VND",
                      amountColor: UIColors.red500,
                      status: "Hoàn Thành",
                      statusColor: UIColors.green500,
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.all(UISizes.width.w16),
            child: UIText(
              title: monthTitle,
              fontStyle: FontStyle.italic,
              titleColor: UIColors.primaryColor,
              titleSize: UISizes.font.sp14,
              fontWeight: FontWeight.w600,
            ),
          ),
          Column(children: transactions),
        ],
      ),
    );
  }

  Widget _buildTransactionItem({
    required String icon,
    required String title,
    required String time,
    required String amount,
    required Color amountColor,
    required String status,
    required Color statusColor,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: UISizes.square.r12),
      padding: EdgeInsets.fromLTRB(
          UISizes.width.w16, 0, UISizes.width.w16, UISizes.width.w16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 30,
                height: 30,
                alignment: Alignment.center,
                child: SvgPicture.asset(icon, width: 24, height: 24),
              ),
              SizedBox(width: UISizes.width.w12),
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
                title: status,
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
