import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'histories_transaction_extensions.dart';

class HistoriesTransactionDialog extends BaseDialog {
  final String time;
  final String amount;
  final String transactionCode;
  final TransactionHistoryType tradingType;
  final StatusTransactionHistoryType status;

  HistoriesTransactionDialog({
    required this.time,
    required this.amount,
    required this.tradingType,
    required this.status,
    required this.transactionCode,
  });

  @override
  Widget headerBuilder(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            UIText(
              title: "Chi tiết giao dịch",
              titleSize: UISizes.font.sp16,
              fontWeight: FontWeight.w600,
              titleColor: UIColors.text,
            ),
            const Spacer(),
            GestureDetector(
              onTap: () {
                context.router.popForced();
              },
              child: SvgPicture.asset(UISvgs.closeSvg),
            ),
          ],
        ),
        SizedBox(height: UISizes.height.h16),
        Divider(color: UIColors.enableBorder, height: UISizes.height.h1),
      ],
    );
  }

  @override
  Widget contentBuilder(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: UISizes.square.r16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: UISizes.height.h16),
                  SvgPicture.asset(status.icon),
                  SizedBox(height: UISizes.height.h16),
                  UIText(
                    title: context.successfullyTransaction,
                    titleSize: UISizes.height.h16,
                    titleColor: UIColors.title,
                  ),
                  SizedBox(height: UISizes.height.h8),
                  UIText(
                    title: amount,
                    titleSize: UISizes.height.h24,
                    titleColor: status.statusColor,
                    fontWeight: FontWeight.w700,
                  )
                ],
              ),
            ],
          ),
          SizedBox(height: UISizes.height.h32),
          _buildDetailRow(
              context.status, status.localized(context), status.statusColor),
          SizedBox(height: UISizes.height.h16),
          _buildDetailRow(context.tradingType, tradingType.localized(context)),
          SizedBox(height: UISizes.height.h16),
          _buildDetailRow(context.time, time),
          SizedBox(height: UISizes.height.h16),
          _buildDetailRow(context.transactionCode, transactionCode),
          SizedBox(height: UISizes.height.h24),
          Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: EdgeInsets.zero,
            child: GestureDetector(
              onTap: () {
                // Đóng dialog hiện tại
                // context.router.pop();
                // Chuyển hướng đến router mới
                // context.router.push(const SupportTicketRoute());
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      UIText(
                        title: "Bạn gặp phải vấn đề trong quá trình giao dịch?",
                        titleColor: UIColors.red400,
                        titleSize: UISizes.font.sp14,
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: UISizes.height.h4),
                      UIText(
                        title: "Gửi phiếu hỗ trợ ngay!",
                        titleColor: UIColors.red600,
                        titleSize: UISizes.font.sp14,
                        fontWeight: FontWeight.w600,
                        textAlign: TextAlign.center,
                        decoration: TextDecoration.underline,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, [Color? color]) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          UIText(
            title: label,
            titleColor: UIColors.title,
            fontWeight: FontWeight.w400,
          ),
          UIText(
            title: value,
            titleColor: color ?? UIColors.text,
          ),
        ],
      ),
    );
  }
}
