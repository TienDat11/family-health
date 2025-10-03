import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/features/pages/payment/bloc/payment_bloc.dart';
import 'package:glasses/features/shared/money_utils.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';

mixin PaymentBottomBarInterface {
  void confirmCheckout();
}

class PaymentBottomBar extends StatelessWidget {
  final VoidCallback? confirmCheckout;

  const PaymentBottomBar({
    super.key,
    this.confirmCheckout,
  });

  @override
  Widget build(BuildContext context) {
    final paddingBottom =
        max(MediaQuery.of(context).padding.bottom, UISizes.height.h16);

    final totalPrice = context.select<PaymentBloc, int>(
      (b) => b.state.totalPrice,
    );
    final isTechDistanceValid = context.select<PaymentBloc, bool>(
          (b) => b.state.isTechDistanceValid,
    );
    return Container(
      padding: EdgeInsets.only(
        bottom: paddingBottom,
        top: UISizes.height.h16,
        left: UISizes.width.w16,
        right: UISizes.width.w16,
      ),
      decoration: BoxDecoration(
        color: UIColors.white,
        boxShadow: [
          BoxShadow(
            color: UIColors.black.withOpacity(0.04),
            blurRadius: UISizes.square.r12,
            offset: const Offset(0, -4),
          )
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UIText(
                  title: context.totalPrice,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                  titleSize: UISizes.font.sp12,
                ),
                SizedBox(height: UISizes.height.h4),
                BlocSelector<PaymentBloc, PaymentState, bool>(
                  selector: (state) => state.isInitialLoading,
                  builder: (_, isInitialLoading) {
                    if (isInitialLoading) {
                      return LoadingSkeleton(
                        height: UISizes.height.h30,
                        width: UISizes.width.w80,
                      );
                    }
                    return UIText(
                      title: context.vnd(MoneyUtils.getServiceMoney(
                        price: totalPrice,
                        discount: 0,
                      )),
                      titleColor: UIColors.primaryColor,
                      fontWeight: FontWeight.w700,
                      titleSize: UISizes.font.sp20,
                    );
                  },
                ),
              ],
            ),
          ),
          UIFullFillButton(
            onPressed: confirmCheckout,
            backgroundColor: UIColors.primary,
            isEnabled: isTechDistanceValid,
            child: Row(
              children: [
                UIText(
                  title: context.confirmPayment,
                  titleColor: UIColors.white,
                  fontWeight: FontWeight.w500,
                  titleSize: UISizes.font.sp13,
                ),
                SizedBox(width: UISizes.width.w4),
                SizedBox(
                  width: UISizes.square.r20,
                  height: UISizes.square.r20,
                  child: SvgPicture.asset(UISvgs.directionRightSvg),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
