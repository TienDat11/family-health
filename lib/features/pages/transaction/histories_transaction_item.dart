import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/data/requests/transaction_params.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/features/pages/transaction/histories_transaction_dialog_details.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'histories_transaction_extensions.dart';

class HistoriesTransactionItem extends StatelessWidget {
  final String time;
  final String amount;
  final String transactionCode;
  final String title;
  final TransactionType type;
  final StatusTransactionHistoryType status;

  const HistoriesTransactionItem({
    super.key,
    required this.time,
    required this.amount,
    required this.title,
    required this.status,
    required this.type,
    required this.transactionCode,
  });

  @override
  Widget build(BuildContext context) {
    LogUtils.d("stauts::: $status");
    return GestureDetector(
      // onTap: () => HistoriesTransactionDialog(
      //     time: time,
      //     amount: amount,
      //     transactionCode: transactionCode,
      //     tradingType: tradingType,
      //     status: status)
      //   ..initialize(context: context)
      //   ..show(),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: 36,
                    height: 30,
                    alignment: Alignment.centerLeft,
                    child: SvgPicture.asset(type.icon, width: 24, height: 24),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        UIText(
                          title: title,
                          titleColor: UIColors.text,
                          titleSize: UISizes.font.sp14,
                          fontWeight: FontWeight.w600,
                        ),
                        SizedBox(height: UISizes.height.h8),
                        UIText(
                          title: time,
                          titleColor: UIColors.title,
                          titleSize: UISizes.font.sp12,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                UIText(
                  title: amount,
                  titleColor: status.statusColor,
                  titleSize: UISizes.font.sp14,
                  fontWeight: FontWeight.w600,
                ),
                UIText(
                  title: status.localized(context),
                  titleColor: status.statusColor,
                  titleSize: UISizes.font.sp12,
                  fontWeight: FontWeight.w400,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
