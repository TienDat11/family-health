import 'package:flutter/material.dart';
import 'package:glasses/features/pages/payment/widgets/payment_used_voucher.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/buttons/app_button_style.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/orders/ui_order_package_item.dart';

class PaymentPackageItemList extends StatelessWidget
    with PaymentVoucherDialogDelegate {
  const PaymentPackageItemList({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: UIColors.white,
      padding: EdgeInsets.all(UISizes.square.r16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          UIText(
            title: "Gói Affordable",
            titleSize: UISizes.font.sp16,
            fontWeight: FontWeight.w600,
            titleColor: UIColors.text,
          ),
          SizedBox(height: UISizes.square.r12),
          ListView.separated(
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemBuilder: (_, __) {
              return const UIOrderPackageItem();
            },
            separatorBuilder: (_, __) {
              return SizedBox(height: UISizes.square.r12);
            },
            itemCount: 3,
          ),
          SizedBox(height: UISizes.square.r12),
          UIOutlinedButton(
            onPressed: () {
              PaymentVoucherDialog()
                ..initialize(context: context)
                ..delegate = this
                ..show();
            },
            style: AppButtonStyle.primaryOutlineButtonStyle,
            isFullWidth: false,
            child: UIText(
              title: context.selectPromotion,
              titleColor: UIColors.primary,
              titleSize: UISizes.font.sp12,
              fontWeight: FontWeight.w500,
            ),
          ),
          const PaymentUsedVoucher(),
        ],
      ),
    );
  }

  @override
  void onChoose() {}
}
