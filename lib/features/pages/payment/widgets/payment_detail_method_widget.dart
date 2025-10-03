import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/entities/user_bank_entity.dart';
import 'package:glasses/domain/enums/payment_method.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/pages/payment-method/widgets/payment_method_item_widget.dart';
import 'package:glasses/features/pages/payment/bloc/payment_bloc.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/labels/ui_rich_text.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class PaymentDetailMethodWidget extends StatelessWidget {
  final PaymentBloc bloc;

  const PaymentDetailMethodWidget({
    super.key,
    required this.bloc,
  });

  @override
  Widget build(BuildContext context) {
    final isInitialLoading = context.select<PaymentBloc, bool>(
      (b) => b.state.isInitialLoading,
    );

    if (isInitialLoading) {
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
                UIText(
                  title: context.changePaymentMethod,
                  titleSize: UISizes.font.sp14,
                  fontWeight: FontWeight.w400,
                  titleColor: UIColors.primaryColor,
                ),
              ],
            ),
            SizedBox(height: UISizes.square.r12),
            LoadingSkeleton(
              height: UISizes.height.h52,
              width: double.maxFinite,
              borderRadius: UISizes.square.r8,
            ),
            SizedBox(height: UISizes.square.r12),
            LoadingSkeleton(
              height: UISizes.height.h16,
              width: double.maxFinite,
              borderRadius: UISizes.square.r8,
            ),
          ],
        ),
      );
    }

    final PaymentMethod method = context.select<PaymentBloc, PaymentMethod>(
      (b) => (b.state.paymentMethod ?? PaymentMethod.cash),
    );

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
              // TODO: CODE SHOW POPUP CHANGE METHOD PAYMENT
              // GestureDetector(
              //   onTap: () {
              //     _onSelectPaymentMethod(context);
              //   },
              //   child: UIText(
              //     title: context.changePaymentMethod,
              //     titleSize: UISizes.font.sp14,
              //     fontWeight: FontWeight.w400,
              //     titleColor: UIColors.primaryColor,
              //   ),
              // ),
            ],
          ),
          SizedBox(height: UISizes.square.r12),
          if (method == PaymentMethod.cash) ...[
            const PaymentMethodCash(),
            // SizedBox(height: UISizes.square.r12),
            // UIRichText(
            //   title: context.depositForPreOrder("*20%*"),
            //   titleSize: UISizes.font.sp12,
            //   fontWeight: FontWeight.w400,
            //   titleColor: UIColors.red500,
            //   fontStyle: FontStyle.italic,
            // ),
          ],
          if (method == PaymentMethod.credit) ...[
            const PaymentMethodCreditCard(),
            // SizedBox(height: UISizes.square.r12),
            // UIRichText(
            //   title: context.depositForPreOrder("*100%*"),
            //   titleSize: UISizes.font.sp12,
            //   fontWeight: FontWeight.w400,
            //   titleColor: UIColors.red500,
            //   fontStyle: FontStyle.italic,
            // ),
          ],
        ],
      ),
    );
  }

  Future<void> _onSelectPaymentMethod(BuildContext context) async {
    final PaymentMethod? method = await context.router.push(PaymentMethodRoute(
      type: bloc.state.paymentMethod ?? PaymentMethod.cash,
    ));
    if (method != null) {
      bloc.add(SelectPaymentMethodEvent(method: method));
    }
  }
}
