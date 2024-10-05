import 'package:flutter/material.dart';
import 'package:glasses/domain/enums/payment_method.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_images.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

class ProfilePaymentBankItem extends StatelessWidget {
  final PaymentBankMethod method;
  final String icon;

  const ProfilePaymentBankItem.viettinbank({
    super.key,
    this.method = PaymentBankMethod.viettinbank,
    this.icon = UIImages.viettinLogo,
  });

  const ProfilePaymentBankItem.techcombank({
    super.key,
    this.method = PaymentBankMethod.techcombank,
    this.icon = UIImages.techcombank,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: UIColors.white,
      padding: EdgeInsets.symmetric(vertical: UISizes.square.r16),
      child: Row(
        children: [
          Image.asset(
            icon,
            height: UISizes.height.h48,
            width: UISizes.width.w48,
          ),
          SizedBox(width: UISizes.square.r12),
          Expanded(
            child: Column(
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
            ),
          )
        ],
      ),
    );
  }
}
