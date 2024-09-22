import 'package:flutter/material.dart';
import 'package:glasses/domain/enums/order_status.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/orders/order_status_mixin.dart';

class OrderDetailInformationWidget extends StatelessWidget
    with OrderStatusMixin {
  final VoidCallback? onViewOrderJourney;

  const OrderDetailInformationWidget({
    super.key,
    this.onViewOrderJourney,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: UIColors.white,
      padding: EdgeInsets.all(UISizes.square.r16),
      child: Wrap(
        runSpacing: UISizes.square.r12,
        children: [
          UIText(
            title: context.orderInfo,
            titleSize: UISizes.font.sp16,
            fontWeight: FontWeight.w600,
            titleColor: UIColors.primaryColor,
          ),
          Row(
            children: [
              Expanded(
                child: UIText(
                  title: context.orderCode,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                  titleSize: UISizes.font.sp14,
                ),
              ),
              UIText(
                title: "FH210451",
                titleColor: UIColors.text,
                fontWeight: FontWeight.w500,
                titleSize: UISizes.font.sp14,
              ),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: UIText(
                  title: context.status,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                  titleSize: UISizes.font.sp14,
                ),
              ),
              getOrderStatus(context, OrderStatus.received),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: UIText(
                  title: context.orderTime,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                  titleSize: UISizes.font.sp14,
                ),
              ),
              UIText(
                title: "09h30 25/07/2024",
                titleColor: UIColors.text,
                fontWeight: FontWeight.w500,
                titleSize: UISizes.font.sp14,
              ),
            ],
          ),
          GestureDetector(
            onTap: onViewOrderJourney,
            child: UIText(
              title: context.viewOrderJourney,
              titleColor: UIColors.yellow700,
              fontWeight: FontWeight.w600,
              titleSize: UISizes.font.sp14,
              fontStyle: FontStyle.italic,
              decoration: TextDecoration.underline,
            ),
          ),
        ],
      ),
    );
  }
}
