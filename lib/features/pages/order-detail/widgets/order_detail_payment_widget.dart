import 'package:flutter/material.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_images.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

class OrderDetailPaymentWidget extends StatelessWidget {
  const OrderDetailPaymentWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: UIColors.white,
      width: double.infinity,
      padding: EdgeInsets.all(UISizes.square.r16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          UIText(
            title: context.paymentMethod,
            titleSize: UISizes.font.sp16,
            fontWeight: FontWeight.w600,
            titleColor: UIColors.text,
          ),
          SizedBox(height: UISizes.square.r12),
          Row(
            children: [
              Image.asset(UIImages.credit),
              SizedBox(width: UISizes.square.r12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  UIText(
                    title: "************226",
                    titleColor: UIColors.text,
                    fontWeight: FontWeight.w600,
                    titleSize: UISizes.font.sp14,
                  ),
                  SizedBox(height: UISizes.square.r8),
                  UIText(
                    title: "Thu Duyên Nguyễn",
                    titleColor: UIColors.text,
                    fontWeight: FontWeight.w400,
                    titleSize: UISizes.font.sp14,
                  ),
                ],
              )
            ],
          ),
        ],
      ),
    );
  }
}
