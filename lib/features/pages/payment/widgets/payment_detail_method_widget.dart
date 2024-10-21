import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/pages/payment-method/widgets/payment_method_item_widget.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

class PaymentDetailMethodWidget extends StatelessWidget {
  const PaymentDetailMethodWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: UIColors.white,
      width: double.infinity,
      padding: EdgeInsets.all(UISizes.square.r16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              UIText(
                title: context.paymentMethod,
                titleSize: UISizes.font.sp16,
                fontWeight: FontWeight.w600,
                titleColor: UIColors.text,
              ),
              const Spacer(),
              SizedBox(width: UISizes.square.r8),
              GestureDetector(
                onTap: () {
                  context.router.push(const PaymentMethodRoute());
                },
                child: UIText(
                  title: context.changePaymentMethod,
                  titleSize: UISizes.font.sp14,
                  fontWeight: FontWeight.w400,
                  titleColor: UIColors.primaryColor,
                ),
              ),
            ],
          ),
          SizedBox(height: UISizes.square.r12),
          const PaymentMethodWallet(),
          SizedBox(height: UISizes.square.r12),
          UIText(
            title: context.depositForPreOrder("20%"),
            titleSize: UISizes.font.sp12,
            fontWeight: FontWeight.w400,
            titleColor: UIColors.red500,
            fontStyle: FontStyle.italic,
          ),
        ],
      ),
    );
  }
}
