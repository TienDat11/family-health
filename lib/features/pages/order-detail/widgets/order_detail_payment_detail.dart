import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/entities/order_entity.dart';
import 'package:glasses/domain/entities/order_payment_entity.dart';
import 'package:glasses/domain/enums/payment_method.dart';
import 'package:glasses/features/pages/order-detail/bloc/order_detail_bloc.dart';
import 'package:glasses/features/shared/money_utils.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';

class OrderDetailPaymentDetail extends StatelessWidget {
  const OrderDetailPaymentDetail({super.key});

  @override
  Widget build(BuildContext context) {
    final isLoading = context.select<OrderDetailBloc, bool>(
      (b) => b.state.isInitialLoading || b.state.loadingPayment,
    );

    if (isLoading) {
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
                LoadingSkeleton(
                  height: UISizes.height.h22,
                  width: UISizes.width.w50,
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
                LoadingSkeleton(
                  height: UISizes.height.h22,
                  width: UISizes.width.w40,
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
                LoadingSkeleton(
                  height: UISizes.height.h28,
                  width: UISizes.width.w100,
                ),
              ],
            ),
            Container(
              decoration: BoxDecoration(
                color: UIColors.green100,
                borderRadius: BorderRadius.circular(UISizes.square.r24),
              ),
              padding: EdgeInsets.symmetric(
                horizontal: UISizes.square.r12,
                vertical: UISizes.square.r4,
              ),
              child: LoadingSkeleton(
                height: UISizes.height.h22,
                width: UISizes.width.w100,
              ),
            ),
          ],
        ),
      );
    }

    final entity = context.select<OrderDetailBloc, OrderEntity?>(
      (b) => b.state.entity,
    );
    final payment = context.select<OrderDetailBloc, OrderPaymentEntity?>(
      (b) => b.state.paymentDetail,
    );

    final isCombo = entity?.type == CartType.combo;
    final isPaid = entity?.isPayment == true;
    final isActivatedCombo =
        (entity?.comboStatusRaw?.toLowerCase() == 'dakichhoat');
    final showPaidPill = isCombo && (isPaid || isActivatedCombo);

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

          _priceRow(
            context,
            label: context.servicePrice,
            amount: payment?.subtotal ?? (entity?.total ?? 0),
          ),

          if ((payment?.discount ?? 0) > 0)
            _priceRow(
              context,
              label: payment?.voucherCode == null
                  ? context.promotionPrice
                  : '${context.promotionPrice} (${payment!.voucherCode})',
              amount: -(payment?.discount ?? 0),
              valueColor: UIColors.red500,
            ),

          if ((payment?.surcharges ?? const []).isNotEmpty)
            ...payment!.surcharges.map((s) => _priceRow(
                  context,
                  label: s.label,
                  amount: s.amount,
                )),

          SizedBox(height: UISizes.height.h8),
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
                title: context.vnd(MoneyUtils.getServiceMoney(
                  price: payment?.total ?? (entity?.total ?? 0),
                  discount: 0,
                )),
                titleColor: UIColors.primaryColor,
                fontWeight: FontWeight.w700,
                titleSize: UISizes.font.sp18,
              ),
            ],
          ),

          SizedBox(height: UISizes.height.h8),
          Wrap(
            spacing: UISizes.width.w8,
            runSpacing: UISizes.height.h8,
            children: [
              _paymentMethodBadge(
                context,
                payment?.paymentMethod,
                entity?.isCashPayment ?? false,
              ),
              if (isCombo)
                showPaidPill
                    ? const PaymentDoneWidget()
                    : const PaymentNotYetWidget(),
            ],
          ),
        ],
      ),
    );
  }
}

class PaymentNotYetWidget extends StatelessWidget {
  const PaymentNotYetWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: UIColors.red100,
        borderRadius: BorderRadius.circular(UISizes.square.r24),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: UISizes.square.r12,
        vertical: UISizes.square.r4,
      ),
      child: UIText(
        title: context.notPaid,
        titleColor: UIColors.red500,
        fontWeight: FontWeight.w400,
        titleSize: UISizes.font.sp14,
        fontStyle: FontStyle.italic,
      ),
    );
  }
}

class PaymentDoneWidget extends StatelessWidget {
  const PaymentDoneWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: UIColors.green100,
        borderRadius: BorderRadius.circular(UISizes.square.r24),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: UISizes.square.r12,
        vertical: UISizes.square.r4,
      ),
      child: UIText(
        title: context.paid,
        titleColor: UIColors.green500,
        fontWeight: FontWeight.w400,
        titleSize: UISizes.font.sp14,
        fontStyle: FontStyle.italic,
      ),
    );
  }
}

Widget _priceRow(
  BuildContext context, {
  required String label,
  required int amount,
  Color? valueColor,
}) {
  return Row(
    children: [
      Expanded(
        child: UIText(
          title: label,
          titleColor: UIColors.title,
          fontWeight: FontWeight.w400,
          titleSize: UISizes.font.sp14,
        ),
      ),
      UIText(
        title: context.vnd(MoneyUtils.getServiceMoney(price: amount, discount: 0)),
        titleColor: valueColor ?? UIColors.text,
        fontWeight: FontWeight.w600,
        titleSize: UISizes.font.sp14,
      ),
    ],
  );
}

Widget _paymentMethodBadge(
  BuildContext context,
  PaymentMethod? method,
  bool isCashFlag,
) {
  final PaymentMethod resolved = method ?? (isCashFlag ? PaymentMethod.cash : PaymentMethod.familyHealthWallet);
  String label;
  Color bg;
  Color fg;
  switch (resolved) {
    case PaymentMethod.cash:
      label = context.cashPayment;
      bg = UIColors.green100;
      fg = UIColors.green500;
      break;
    case PaymentMethod.momo:
      label = 'MoMo';
      bg = UIColors.red100;
      fg = UIColors.red500;
      break;
    case PaymentMethod.credit:
      label = context.selectCreditCardType; // closest available text key
      bg = UIColors.blue100;
      fg = UIColors.primaryColor;
      break;
    case PaymentMethod.techcombank:
      label = 'Techcombank';
      bg = UIColors.blue100;
      fg = UIColors.primaryColor;
      break;
    case PaymentMethod.familyHealthWallet:
    default:
      label = context.familyHealthWallet;
      bg = UIColors.yellow100;
      fg = UIColors.text;
      break;
  }

  return Container(
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(UISizes.square.r24),
    ),
    padding: EdgeInsets.symmetric(
      horizontal: UISizes.square.r12,
      vertical: UISizes.square.r4,
    ),
    child: UIText(
      title: label,
      titleColor: fg,
      fontWeight: FontWeight.w400,
      titleSize: UISizes.font.sp14,
      fontStyle: FontStyle.italic,
    ),
  );
}
