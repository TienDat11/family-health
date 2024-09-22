import 'package:flutter/material.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

class PaymentDetailPriceWidget extends StatelessWidget {
  const PaymentDetailPriceWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: UIColors.white,
      padding: EdgeInsets.all(UISizes.square.r16),
      child: Wrap(
        runSpacing: UISizes.square.r12,
        children: [
          UIText(
            title: context.paymentDetail,
            titleSize: UISizes.font.sp16,
            fontWeight: FontWeight.w600,
            titleColor: UIColors.text,
          ),
          Row(
            children: [
              Expanded(
                child: UIText(
                  title: context.servicePrice,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                  titleSize: UISizes.font.sp14,
                ),
              ),
              UIText(
                title: context.vnd("600.000"),
                titleColor: UIColors.text,
                fontWeight: FontWeight.w600,
                titleSize: UISizes.font.sp14,
              ),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: UIText(
                  title: context.promotionPrice,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                  titleSize: UISizes.font.sp14,
                ),
              ),
              UIText(
                title: context.vnd("600.000"),
                titleColor: UIColors.text,
                fontWeight: FontWeight.w600,
                titleSize: UISizes.font.sp14,
              ),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: UIText(
                  title: context.surchargePrice,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                  titleSize: UISizes.font.sp14,
                ),
              ),
              UIText(
                title: context.vnd("600.000"),
                titleColor: UIColors.text,
                fontWeight: FontWeight.w600,
                titleSize: UISizes.font.sp14,
              ),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: UIText(
                  title: context.paymentInAdvanceRequired,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                  titleSize: UISizes.font.sp14,
                ),
              ),
              UIText(
                title: context.vnd("200.000"),
                titleColor: UIColors.text,
                fontWeight: FontWeight.w600,
                titleSize: UISizes.font.sp14,
              ),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: UIText(
                  title: context.totalPrice,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w500,
                  titleSize: UISizes.font.sp16,
                ),
              ),
              UIText(
                title: context.vnd("600.000"),
                titleColor: UIColors.primaryColor,
                fontWeight: FontWeight.w700,
                titleSize: UISizes.font.sp18,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
